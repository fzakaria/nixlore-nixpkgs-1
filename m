From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libppd: fix cross build
Date: Sun, 19 Jan 2025 10:04:46 +0000
Message-ID: <370283.rc1921517093@nixpkgs.nixlore.dev>
In-Reply-To: <370283.rc1921511546@nixpkgs.nixlore.dev>
References: <370283@nixpkgs.nixlore.dev> <370283.rc1921511546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370283#discussion_r1921517093
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libppd/package.nix b/pkgs/by-name/li/libppd/package.nix
> @@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
>      cups
>    ];
>    buildInputs = [
> +    cups
>      ghostscript
>      libcupsfilters

#374997

Forgot to PR that fix first.
