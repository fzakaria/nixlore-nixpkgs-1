From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: 9.3.1 -> 9.3.2
Date: Mon, 19 May 2025 07:26:22 +0000
Message-ID: <408587.rc2095022190@nixpkgs.nixlore.dev>
In-Reply-To: <408587.patch.392156d6a618@nixpkgs.nixlore.dev>
References: <408587@nixpkgs.nixlore.dev> <408587.patch.392156d6a618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408587#discussion_r2095022190
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -113,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        lzcunt
>        phip1611
> +      prince213

Nice, thanks for offering help to maintain this! I'm however not sure what the process is for adding more maintainers when there are already quite a few? What do the other maintainers say?
