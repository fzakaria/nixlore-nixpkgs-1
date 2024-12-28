From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: 1.3.2 -> 1.4.1
Date: Sat, 28 Dec 2024 19:13:30 +0000
Message-ID: <368892.rc1898975106@nixpkgs.nixlore.dev>
In-Reply-To: <368892.patch.574fc453f287@nixpkgs.nixlore.dev>
References: <368892@nixpkgs.nixlore.dev> <368892.patch.574fc453f287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368892#discussion_r1898975106
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
> @@ -33,23 +33,23 @@ let
> [...]
>      repo = "justbuild";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-N9K1n2ttxhD0q2BXprt/nQdQseUtpaFmEZUcxRJV5C8=";
> +    hash = "sha256-asbJdm50srMinr8sguGR3rWT7YXm75Zjm2Dvj53PpMc=";
>    };
>  
>    bazelapi = fetchurl {
>      url = "https://github.com/bazelbuild/remote-apis/archive/e1fe21be4c9ae76269a5a63215bb3c72ed9ab3f0.tar.gz";

this shouldn't be a problem

same url should become the same hash
