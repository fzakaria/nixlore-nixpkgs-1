From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armcord: package from source
Date: Sun, 04 Aug 2024 20:59:09 +0000
Message-ID: <330251.rc1703395171@nixpkgs.nixlore.dev>
In-Reply-To: <330251.rc1702627727@nixpkgs.nixlore.dev>
References: <330251@nixpkgs.nixlore.dev> <330251.rc1702627727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330251#discussion_r1703395171
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
> @@ -1,141 +1,83 @@
> [...]
>      runHook postInstall
>    '';
>  
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "armcord";
> +      desktopName = "ArmCord";
> +      exec = "${placeholder "out"}/bin/armcord %U";

I fixed this in a new PR I made, thanks for the info :}
