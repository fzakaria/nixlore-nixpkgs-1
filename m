From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: make overridable
Date: Sat, 19 Apr 2025 13:02:49 +0000
Message-ID: <399999.rc2051472033@nixpkgs.nixlore.dev>
In-Reply-To: <399999.patch.c07b1a9fed64@nixpkgs.nixlore.dev>
References: <399999@nixpkgs.nixlore.dev> <399999.patch.c07b1a9fed64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399999#discussion_r2051472033
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -69,7 +69,7 @@ let
>    });
>  
>  in

Is it by design that these attributes are still outside of `finalAttrs` scope?
