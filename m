From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecating ueberzug in favor of ueberzugpp
Date: Sun, 11 Feb 2024 08:04:27 +0000
Message-ID: <287962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287962
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ueberzug` [has been archived since Jan 8, 2023](https://github.com/seebye/ueberzug/blob/master/README.md), but these packages still depend on it:

- [ ] `pkgs/applications/audio/miniplayer`
- [ ] `pkgs/applications/audio/ncspot`
- [ ] `pkgs/applications/editors/vim/plugins/overrides.nix` - `magma-nvim-goose`
- [ ] `pkgs/applications/file-managers/lf/ctpv.nix`
- [ ] `pkgs/applications/video/adl` (nobody maintains, don't know how to get it working at all)
- [ ] `pkgs/development/haskell-modules/hackage-packages.nix` - `haskellPackages.ueberzug` (marked as broken)

Please check if switching to `ueberzugpp` is possible. If it doesn't work, consider submitting an issue upstream or removing related dependencies.

@azahi @marsam @wesleyjrz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287962
