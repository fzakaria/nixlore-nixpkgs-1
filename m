From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix impure configure phase
Date: Sun, 30 Jun 2024 06:55:22 +0000
Message-ID: <322799.rc1660085856@nixpkgs.nixlore.dev>
In-Reply-To: <322799.rc1659610155@nixpkgs.nixlore.dev>
References: <322799@nixpkgs.nixlore.dev> <322799.rc1659610155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322799#discussion_r1660085856
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -54,14 +54,14 @@ let
>  
>      strictDeps = true;
>  
> +    __structuredAttrs = true;

Updated the PR to use `configureScript`.
