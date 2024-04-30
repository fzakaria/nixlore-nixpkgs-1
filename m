From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: 0.14.1 -> 0.15.0; added feature checks
Date: Tue, 30 Apr 2024 03:54:47 +0000
Message-ID: <307726.rc1584096070@nixpkgs.nixlore.dev>
In-Reply-To: <307726.rc1584074875@nixpkgs.nixlore.dev>
References: <307726@nixpkgs.nixlore.dev> <307726.rc1584074875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307726#discussion_r1584096070
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
> @@ -17,20 +17,26 @@
>  , rustPlatform
>  , lib
>  , fetchFromGitHub
> +, luajit
> +, luajitPackages
> +, libpulseaudio
> +, features ? []

I'll add both `buildNoDefaultFeatures = true` and `buildFeatures = features`, taking into account the logic you mentioned
