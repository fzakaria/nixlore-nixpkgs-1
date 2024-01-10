From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: init at 1.2.35
Date: Wed, 10 Jan 2024 18:54:57 +0000
Message-ID: <279891.rc1447800819@nixpkgs.nixlore.dev>
In-Reply-To: <279891.r1813901983@nixpkgs.nixlore.dev>
References: <279891@nixpkgs.nixlore.dev> <279891.r1813901983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279891#discussion_r1447800819
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35066,6 +35066,8 @@ with pkgs;
>  
>    rootlesskit = callPackage ../tools/virtualization/rootlesskit { };
>  
> +  rosa = callPackage ../applications/networking/cluster/rosa { };

Move it to the pkgs/by-name hierarchy
