From: "offsetcyan" <offsetcyan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_language_platform: rename to erlang-language-platform
Date: Fri, 04 Apr 2025 20:49:21 +0000
Message-ID: <396119.rc2029418788@nixpkgs.nixlore.dev>
In-Reply-To: <396119.rc2029415845@nixpkgs.nixlore.dev>
References: <396119@nixpkgs.nixlore.dev> <396119.rc2029415845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396119#discussion_r2029418788
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7424,7 +7424,7 @@ with pkgs;
>    # 28 is pre-release
>    beamMinimal28Packages = dontRecurseIntoAttrs beam_minimal.packages.erlang_28.beamPackages;
>  
> -  erlang_language_platform = callPackage ../by-name/er/erlang-language-platform/package.nix { };
> +  erlang-language-platform = callPackage ../by-name/er/erlang-language-platform/package.nix { };

Thanks for clarifying.
