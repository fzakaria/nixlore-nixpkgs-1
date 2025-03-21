From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: add arm package
Date: Fri, 21 Mar 2025 11:23:38 +0000
Message-ID: <391709.rc2007375214@nixpkgs.nixlore.dev>
In-Reply-To: <391709.patch.9cc14708b60a@nixpkgs.nixlore.dev>
References: <391709@nixpkgs.nixlore.dev> <391709.patch.9cc14708b60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391709#discussion_r2007375214
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/ticktick/package.nix b/pkgs/by-name/ti/ticktick/package.nix
> @@ -71,8 +85,11 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Powerful to-do & task management app with seamless cloud synchronization across all your devices";
>      homepage = "https://ticktick.com/home/";
>      license = licenses.unfree;
> -    maintainers = with maintainers; [ hbjydev ];
> -    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [
> +      hbjydev
> +      jonocodes

You need to add yourself to the maintainers file as part of this PR too, this fails builds currently.
