From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Mon, 04 Mar 2024 15:17:51 +0000
Message-ID: <291451.rc1511335118@nixpkgs.nixlore.dev>
In-Reply-To: <291451.rc1511311318@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev> <291451.rc1511311318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#discussion_r1511335118
X-GitHub-Login: imadnyc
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

This is handled by nixpkgs, not on a per package basis. Like you already can't install a darwin app on linux even if it doesn't have an explicit throw.
