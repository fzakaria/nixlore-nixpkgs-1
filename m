From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Sun, 06 Jul 2025 14:03:37 +0000
Message-ID: <422792.rc2188324456@nixpkgs.nixlore.dev>
In-Reply-To: <422792.patch.cea6d77f662d@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev> <422792.patch.cea6d77f662d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#discussion_r2188324456
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
> @@ -147,11 +147,7 @@ stdenv.mkDerivation {
>        "''${gappsWrapperArgs[@]}" \
>        --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
>        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}

```suggestion
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]} \
```
