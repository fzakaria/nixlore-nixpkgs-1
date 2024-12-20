From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] equicord: 1.10.6 -> 1.10.8; add update script
Date: Fri, 20 Dec 2024 08:01:54 +0000
Message-ID: <364064.rc1893600340@nixpkgs.nixlore.dev>
In-Reply-To: <364064.rc1893521470@nixpkgs.nixlore.dev>
References: <364064@nixpkgs.nixlore.dev> <364064.rc1893521470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364064#discussion_r1893600340
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equicord/package.nix b/pkgs/by-name/eq/equicord/package.nix
> @@ -9,13 +9,13 @@
> [...]
> +  version = "1.10.8";
>  
>    src = fetchFromGitHub {
>      owner = "Equicord";
>      repo = "Equicord";
> -    rev = "935a5eaf6e5894294ec45ec540e9ecb07e850de0";
> -    hash = "sha256-dfOzASBP0dEArJXuddLfPLZ7IcsEfKll+ju1jcHarNk=";
> +    rev = "refs/tags/v${finalAttrs.version}";

Please rebase, tag argument was not exposed previously. Should be fixed with https://github.com/NixOS/nixpkgs/commit/ce33e20a03de383dea7d04ec5680d342a8345493
