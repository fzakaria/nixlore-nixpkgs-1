From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Wed, 28 Feb 2024 16:23:59 +0000
Message-ID: <287908.rc1506240725@nixpkgs.nixlore.dev>
In-Reply-To: <287908.rc1505965425@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev> <287908.rc1505965425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#discussion_r1506240725
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +'';
> +
> +in
> +
> +
> +buildNpmPackage rec {
> +  pname = "sillytavern";
> +  version = "1.11.4";

Done
