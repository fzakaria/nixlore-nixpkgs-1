From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.langchain-*: 250306 update
Date: Wed, 12 Mar 2025 22:08:05 +0000
Message-ID: <387775.rc1992363571@nixpkgs.nixlore.dev>
In-Reply-To: <387775.rc1992349078@nixpkgs.nixlore.dev>
References: <387775@nixpkgs.nixlore.dev> <387775.rc1992349078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387775#discussion_r1992363571
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
> @@ -40,7 +40,7 @@
>  
>  buildPythonPackage rec {
>    pname = "langchain";
> -  version = "0.3.18";
> +  version = "0.3.20";

:facepalm: that was dumb.

I updated the hash and had to remove blockbuster as in other langchain packages.
