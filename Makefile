ALACRITTY_COMMIT := $(shell yq '.modules[] | .. | select(.name?=="alacritty").sources[0].commit' com.github.Matoking.protontricks.yml)
ALACRITTY_REPO := https://github.com/alacritty/alacritty.git

.PHONY: regenerate-sources

regenerate-sources:
	rm -rf /tmp/alacritty
	git clone --depth 1 --revision $(ALACRITTY_COMMIT) $(ALACRITTY_REPO) /tmp/alacritty
	flatpak run --filesystem=/tmp --command=flatpak-cargo-generator org.flatpak.Builder /tmp/alacritty/Cargo.lock -o cargo-sources.json \
		|| (echo 'Could not generate sources, ensure org.flatpak.Builder is installed'; exit 1)
