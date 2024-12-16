From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pomegranate: 0.14.8 -> 1.1.0
Date: Mon, 16 Dec 2024 22:07:32 +0000
Message-ID: <365695.rc1887643177@nixpkgs.nixlore.dev>
In-Reply-To: <365695@nixpkgs.nixlore.dev>
References: <365695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365695#discussion_r1887643177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
> @@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    __darwinAllowLocalNetworking = true;
>  
> -  doCheck = true;
> +  doCheck = false;

Why? Add a comment and put this change in a separate commit.
