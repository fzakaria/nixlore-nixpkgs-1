From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.icicles: init at 0-unstable-2023-07-27
Date: Sat, 27 Jul 2024 18:19:01 +0000
Message-ID: <330475.rc1693999996@nixpkgs.nixlore.dev>
In-Reply-To: <330475.patch.8475e1027620@nixpkgs.nixlore.dev>
References: <330475@nixpkgs.nixlore.dev> <330475.patch.8475e1027620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330475#discussion_r1693999996
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -45,6 +45,8 @@ in
>  
>    helm-words = callPackage ./manual-packages/helm-words { };

We should replicate the by-name trick here too
