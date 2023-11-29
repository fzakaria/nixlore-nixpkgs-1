From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.9.0 -> 0.9.1
Date: Wed, 29 Nov 2023 09:24:30 +0000
Message-ID: <270841.c1831520700@nixpkgs.nixlore.dev>
In-Reply-To: <270841@nixpkgs.nixlore.dev>
References: <270841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270841#issuecomment-1831520700
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 270841` (getting errors):

```
$ nix build --nix-path nixpkgs=/home/valentin/.cache/nixpkgs-review/pr-270841/nixpkgs nixpkgs-overlays=/tmp/tmpggvasicg --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/valentin/.cache/nixpkgs-review/pr-270841/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/270841

2 packages marked as broken and skipped:
resholve resholve.dist

25 packages built:
aaxtomp3 arch-install-scripts bash-preexec bashup-events32 bashup-events44 bats dgoss git-ftp ix kicadAddons.kikit kicadAddons.kikit-library kikit kikit.dist locate-dominating-file mons msmtp packcc pdf2odt pdfmm s0ix-selftest-tool shunit2 wgnord wsl-vpnkit yadm zxfer
```

Ubuntu 22.04 in WSL2
