From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] railway-travel: init at 2.4.0
Date: Mon, 01 Apr 2024 16:02:50 +0000
Message-ID: <299999.rc1546508013@nixpkgs.nixlore.dev>
In-Reply-To: <299999.rc1546474713@nixpkgs.nixlore.dev>
References: <299999@nixpkgs.nixlore.dev> <299999.rc1546474713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299999#discussion_r1546508013
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/railway-travel/package.nix b/pkgs/by-name/ra/railway-travel/package.nix
> @@ -0,0 +1,76 @@
> +{
> +  lib,

This is [the style in RFC 166](https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md#function-declaration), so not your fault.
