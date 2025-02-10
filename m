From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mihomo-party: refactor
Date: Mon, 10 Feb 2025 19:49:10 +0000
Message-ID: <378344.rc1949784984@nixpkgs.nixlore.dev>
In-Reply-To: <378344.patch.09e97e00caf7@nixpkgs.nixlore.dev>
References: <378344@nixpkgs.nixlore.dev> <378344.patch.09e97e00caf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378344#discussion_r1949784984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
> @@ -56,32 +50,32 @@ stdenv.mkDerivation {
> [...]
> +      --add-rpath ${
>          lib.makeLibraryPath [
>            libGL
> +          udev
> +          libayatana-appindicator
>          ]
> -      }"
> +      }  $out/app/mihomo-party/mihomo-party

```suggestion
      } $out/app/mihomo-party/mihomo-party
```
