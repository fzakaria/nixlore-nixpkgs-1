From: "shad0wcrawl3r" <shad0wcrawl3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Wed, 06 Mar 2024 14:57:00 +0000
Message-ID: <291451.rc1514629071@nixpkgs.nixlore.dev>
In-Reply-To: <291451.rc1511311318@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev> <291451.rc1511311318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#discussion_r1514629071
X-GitHub-Login: shad0wcrawl3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
> @@ -0,0 +1,22 @@
> +{ lib
> +, appimageTools
> +, fetchurl
> +
> +}:

I always assumed this section was kept to notify `nix` that the package is only available for the specified platform.
