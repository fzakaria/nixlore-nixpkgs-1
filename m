From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auctex: remove
Date: Thu, 03 Oct 2024 05:53:57 +0000
Message-ID: <346026.rc1785665863@nixpkgs.nixlore.dev>
In-Reply-To: <346026.patch.3c5dfbe409f1@nixpkgs.nixlore.dev>
References: <346026@nixpkgs.nixlore.dev> <346026.patch.3c5dfbe409f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346026#discussion_r1785665863
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4999,8 +4999,6 @@ with pkgs;
>      ocamlPackages = ocaml-ng.ocamlPackages_4_14;
>    };
>  
> -  auctex = callPackage ../tools/typesetting/tex/auctex { };

An alias should be added for a deleted attribute.
