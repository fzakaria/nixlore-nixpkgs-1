From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: 8.2 -> 8.3
Date: Wed, 24 Apr 2024 15:15:58 +0000
Message-ID: <306348.rc1578070329@nixpkgs.nixlore.dev>
In-Reply-To: <306348.rc1577954714@nixpkgs.nixlore.dev>
References: <306348@nixpkgs.nixlore.dev> <306348.rc1577954714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306348#discussion_r1578070329
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -31,13 +31,13 @@ assert lib.assertMsg (stdenv.isLinux || !gamemodeSupport) "gamemodeSupport is on
> [...]
>      owner = "PrismLauncher";
>      repo = "PrismLauncher";
>      rev = finalAttrs.version;
> -    hash = "sha256-4VsoxZzi/EfEsnDvvwzg2xhj7j5B+k3gvaSqwJFDweE=";
> +    hash = "sha256-1YGzCgNdzscnOVeNlHMFJa0RbMo6C2qQjtBOeDxHakI=";
>    };
>  
>    nativeBuildInputs = [ extra-cmake-modules cmake jdk17 ninja stripJavaArchivesHook ];

Java 17 is only used for building in this derivation. Note that there is a separated wrapper derivation that does include Java versions 8, 17 and 21.
