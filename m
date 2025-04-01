From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-macport: 29.4 -> 30.1
Date: Tue, 01 Apr 2025 02:26:12 +0000
Message-ID: <393512.rc2022038454@nixpkgs.nixlore.dev>
In-Reply-To: <393512.patch.e69459daa70f@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev> <393512.patch.e69459daa70f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512#discussion_r2022038454
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -31,8 +32,8 @@ let
>              }
>            );
>            "macport" = (
> -            fetchFromBitbucket {
> -              owner = "mituharu";

Was this abandoned, or it is just dormant?
