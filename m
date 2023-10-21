From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.CoreSymbolication: refactor, unstable-2018-04-08 -> unstable-2018-06-17
Date: Sat, 21 Oct 2023 23:44:54 +0000
Message-ID: <262363.rc1367812293@nixpkgs.nixlore.dev>
In-Reply-To: <262363.rc1367810593@nixpkgs.nixlore.dev>
References: <262363@nixpkgs.nixlore.dev> <262363.rc1367810593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262363#discussion_r1367812293
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/CoreSymbolication/default.nix b/pkgs/os-specific/darwin/CoreSymbolication/default.nix
> @@ -1,19 +1,23 @@
> [...]
> +  version = "unstable-2018-06-17";
>  
>    src = fetchFromGitHub {
> -    repo = name;
> +    repo = "CoreSymbolication";
>      owner = "matthewbauer";
>      rev = "671fcb66c82eac1827f3f53dc4cc4e9b1b94da0a";
>      sha256 = "0qpw46gwgjxiwqqjxksb8yghp2q8dwad6hzaf4zl82xpvk9n5ahj";

I've split this up into two commits
