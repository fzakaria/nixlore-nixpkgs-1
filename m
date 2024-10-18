From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: Expose checkValidity and add to all-packages
Date: Fri, 18 Oct 2024 23:58:22 +0000
Message-ID: <339597.rc1807113655@nixpkgs.nixlore.dev>
In-Reply-To: <339597.patch.ca0bd35097d7@nixpkgs.nixlore.dev>
References: <339597@nixpkgs.nixlore.dev> <339597.patch.ca0bd35097d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339597#discussion_r1807113655
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -226,6 +226,8 @@ with pkgs;
>        }
>      '');
>  
> +  checkMeta = callPackage ../stdenv/generic/check-meta.nix { };

Why this does not trigger by-name checks?
