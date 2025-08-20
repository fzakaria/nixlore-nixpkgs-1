From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: init at 9.0.0
Date: Wed, 20 Aug 2025 17:55:24 +0000
Message-ID: <421047.rc2288901078@nixpkgs.nixlore.dev>
In-Reply-To: <421047.rc2288874714@nixpkgs.nixlore.dev>
References: <421047@nixpkgs.nixlore.dev> <421047.rc2288874714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421047#discussion_r2288901078
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7252,10 +7252,12 @@ with pkgs;
>  
>    gradle_7-unwrapped = callPackage gradle-packages.gradle_7 { };
>    gradle_8-unwrapped = callPackage gradle-packages.gradle_8 { };
> +  gradle_9-unwrapped = callPackage gradle-packages.gradle_9 { };

There is precedent for adding a new version/variant to an existing package. I can't remember who I spoke to at Nix Vegas about this, but someone knowledgeable who said it was "ok". I also have personally had similar PRs merged.

(And since we plan to remove version 7 before too long there will be no net increase in the number of packages.)
