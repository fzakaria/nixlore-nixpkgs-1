From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump and rename siduck76-st > st-snazzy
Date: Fri, 29 Nov 2024 22:33:38 +0000
Message-ID: <360236.rc1863973010@nixpkgs.nixlore.dev>
In-Reply-To: <360236.patch.dbe6cd859a9e@nixpkgs.nixlore.dev>
References: <360236@nixpkgs.nixlore.dev> <360236.patch.dbe6cd859a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360236#discussion_r1863973010
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/st-snazzy/package.nix b/pkgs/by-name/st/st-snazzy/package.nix
> @@ -42,10 +44,10 @@ stdenv.mkDerivation rec {
> [...]
> -    homepage = "https://github.com/siduck76/st";
> -    description = "Fork of st with many add-ons";
> +    homepage = "https://github.com/siduck/st";
> +    description = "snazzy terminal (suckless + beautiful)";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ ];
> +    maintainers = with maintainers; [ AndersonTorres ];
>      platforms = platforms.linux;

You are refactoring the whole package. Drop the `with lib;`, its deprecated for a while now.
