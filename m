From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: remove `python` from dependencies
Date: Mon, 15 Apr 2024 16:15:03 +0000
Message-ID: <304313.rc1566047612@nixpkgs.nixlore.dev>
In-Reply-To: <304313.rc1566020900@nixpkgs.nixlore.dev>
References: <304313@nixpkgs.nixlore.dev> <304313.rc1566020900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304313#discussion_r1566047612
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -306,40 +291,6 @@ let
>      };
>  
>      passthru = {
> -      shellPath = "/bin/fish";

Fixed.
