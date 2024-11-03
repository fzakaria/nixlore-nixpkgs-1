From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_2: 3.2.4 -> 3.2.5
Date: Sun, 03 Nov 2024 10:41:49 +0000
Message-ID: <352560.rc1826952006@nixpkgs.nixlore.dev>
In-Reply-To: <352560.patch.802d2c87196d@nixpkgs.nixlore.dev>
References: <352560@nixpkgs.nixlore.dev> <352560.patch.802d2c87196d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352560#discussion_r1826952006
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -307,8 +307,8 @@ in {
>    };
>  
>    ruby_3_2 = generic {
> -    version = rubyVersion "3" "2" "4" "";
> -    hash = "sha256-xys8XDBILcoYsPhoyQdfP0fYFo6vYm1OaCzltZyFhpI=";
> +    version = rubyVersion "3" "2" "5" "";
> +    hash = "sha256-7wYQtJj2D7XP13tRrbPBD0yo7ZoXy4fGHlvqMUrDShY=";
>      cargoHash = "sha256-6du7RJo0DH+eYMOoh3L31F3aqfR5+iG1iKauSV1uNcQ=";

I checked that the cargoHash doesn't need updating.
