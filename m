From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.{idea,pycharm}-community-src: 2024.3.1.1 -> 2025.1.1.1, refactor
Date: Thu, 01 May 2025 09:15:59 +0000
Message-ID: <402057.rc2070043824@nixpkgs.nixlore.dev>
In-Reply-To: <402057.rc2062616762@nixpkgs.nixlore.dev>
References: <402057@nixpkgs.nixlore.dev> <402057.rc2062616762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402057#discussion_r2070043824
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -22,45 +22,57 @@
> [...]
> +  };
>  
>    ideaSrc = fetchFromGitHub {
>      owner = "jetbrains";
>      repo = "intellij-community";
>      rev = "${buildType}/${buildNumber}";
> -    hash = ideaHash;
> +    sha256 = ideaHash;

Already refactored.
