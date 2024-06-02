From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muffon: init at 2.0.3
Date: Sun, 02 Jun 2024 19:40:32 +0000
Message-ID: <279560.rc1623640856@nixpkgs.nixlore.dev>
In-Reply-To: <279560.rc1623627097@nixpkgs.nixlore.dev>
References: <279560@nixpkgs.nixlore.dev> <279560.rc1623627097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279560#discussion_r1623640856
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muffon/package.nix b/pkgs/by-name/mu/muffon/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +, makeWrapper
> +}:
> +
> +let
> +  pname = "muffon";
> +  version = "2.0.3";
> +  src = fetchurl {
> +    url = "https://github.com/staniel359/${pname}/releases/download/v${version}/${pname}-${version}-linux-x86_64.AppImage";

If you really want me to check what you have changed in the file, please just copy the changed files only, it will be easier and faster for me to check.
