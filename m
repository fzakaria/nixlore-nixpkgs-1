From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: 9.3.1 -> 9.3.2
Date: Mon, 19 May 2025 07:40:47 +0000
Message-ID: <408587.rc2095053418@nixpkgs.nixlore.dev>
In-Reply-To: <408587.rc2095022190@nixpkgs.nixlore.dev>
References: <408587@nixpkgs.nixlore.dev> <408587.rc2095022190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408587#discussion_r2095053418
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -113,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        lzcunt
>        phip1611
> +      prince213

Hi @phip1611, maintainer status itself doesn't grant much power and based on my experience it's unlikely an issue. Still, I'm open about this and let's see others' opinions.
