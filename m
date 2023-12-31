From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Sun, 31 Dec 2023 12:23:09 +0000
Message-ID: <276997.rc1438875475@nixpkgs.nixlore.dev>
In-Reply-To: <276997.rc1438871904@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.rc1438871904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1438875475
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +, makeDesktopItem
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "maltego";
> +  version = "4.6.0";
> +  src = fetchzip {
> +    url = "https://downloads.maltego.com/maltego-v4/linux/Maltego.v${version}.linux.zip";

Yes. I tested it in a Apple MacOS Sonoma (M1 processor)
