From: "Amondale" <Amondale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: GTK 2 removal
Date: Tue, 03 Nov 2026 17:47:31 +0000
Message-ID: <410814.c6611318137@nixpkgs.nixlore.dev>
In-Reply-To: <410814@nixpkgs.nixlore.dev>
References: <410814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410814#issuecomment-6611318137
X-GitHub-Login: Amondale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like a potential problem for nixos 26.11 release, unless package maintainers (unfree nvidia) are looking at a way to migrate 470 drivers to gtk4 -- doubtful 🔢  nouveau has ceased to work for me since 26.05:

while evaluating derivation 'nvidia-settings-470.256.02'
...
 error: Refusing to evaluate package 'gtk+-2.24.33' in /nix/store/8mb4s1lm1bcazn9awflmw7bgdhnvcvic-source/pkgs/by-name/gt/gtk2/package.nix:155 because it has problems:
       - broken: gtk2 will be removed because because its final release 2.24.33 happened in December 2020.
       Packages using it should be migrated to gtk3 or gtk4 before NixOS 27.05.
