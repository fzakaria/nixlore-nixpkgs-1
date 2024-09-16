From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate packages to by-name
Date: Mon, 16 Sep 2024 16:55:26 +0000
Message-ID: <341412.rc1761511864@nixpkgs.nixlore.dev>
In-Reply-To: <341412.rc1761456719@nixpkgs.nixlore.dev>
References: <341412@nixpkgs.nixlore.dev> <341412.rc1761456719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341412#discussion_r1761511864
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -429,8 +425,6 @@ with pkgs;
>    };
>  
>    cereal = cereal_1_3_0;

This is a "green alias", because some packages don't work with the newer version.
