From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: fix x86_64-darwin build
Date: Sat, 10 Feb 2024 13:31:14 +0000
Message-ID: <283514.rc1485110469@nixpkgs.nixlore.dev>
In-Reply-To: <283514.rc1477367707@nixpkgs.nixlore.dev>
References: <283514@nixpkgs.nixlore.dev> <283514.rc1477367707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283514#discussion_r1485110469
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -27,12 +27,12 @@
> [...]
>    # MacOS / darwin
> -, darwin
>  , ApplicationServices
>  , Carbon
>  , Cocoa
>  , CoreServices
>  , ScreenSaver
> +, UserNotifications ? null

Done in commit 7bf7cb5a576fc72ccca5bb217fbb625e0c1a27af.
