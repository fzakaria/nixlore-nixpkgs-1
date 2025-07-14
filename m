From: "geodic" <geodic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Mon, 14 Jul 2025 21:29:26 +0000
Message-ID: <368048.rc2205861725@nixpkgs.nixlore.dev>
In-Reply-To: <368048.rc2131963312@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.rc2131963312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r2205861725
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,234 @@
> [...]
> +  copyDesktopItems,
> +  jq,
> +  moreutils,
> +  applyPatches,
> +}:
> +
> +let
> +  tabby = rec {

Is there a more idiomatic way to accomplish this?
