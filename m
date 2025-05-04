From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-modules: keep things sorted
Date: Sun, 04 May 2025 18:37:49 +0000
Message-ID: <401492.rc2072680847@nixpkgs.nixlore.dev>
In-Reply-To: <401492.rc2072679405@nixpkgs.nixlore.dev>
References: <401492@nixpkgs.nixlore.dev> <401492.rc2072679405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401492#discussion_r2072680847
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -174,11 +175,6 @@ self: super:
>      }
>    );
>  
> -  #######################################

Ah, sure. We don't need to remove that anymore now that we don't sort. Reverted that part.
