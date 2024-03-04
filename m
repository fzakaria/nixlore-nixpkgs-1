From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Mon, 04 Mar 2024 15:16:55 +0000
Message-ID: <291451.rc1511333671@nixpkgs.nixlore.dev>
In-Reply-To: <291451.rc1511302781@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev> <291451.rc1511302781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#discussion_r1511333671
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +, appimageTools
> +, fetchurl
> +
> +}:
> +appimageTools.wrapType2  rec  {
> +  pname = "zoho-mail";
> +  version = "1.6.1";
> +

To my understanding, appimages already bundle dependencies with it?
