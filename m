From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate packages to by-name
Date: Mon, 16 Sep 2024 17:27:17 +0000
Message-ID: <341412.rc1761567534@nixpkgs.nixlore.dev>
In-Reply-To: <341412.rc1761457702@nixpkgs.nixlore.dev>
References: <341412@nixpkgs.nixlore.dev> <341412.rc1761457702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341412#discussion_r1761567534
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5100,22 +5055,8 @@ with pkgs;
>  
>    # Keep the old PGF since some documents don't render properly with
>    # the new one.

Removed.
