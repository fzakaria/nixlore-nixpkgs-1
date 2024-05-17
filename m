From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Fri, 17 May 2024 23:58:56 +0000
Message-ID: <310343.rc1605619915@nixpkgs.nixlore.dev>
In-Reply-To: <310343.rc1605619486@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.rc1605619486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1605619915
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5384,6 +5384,8 @@ with pkgs;
>      protobuf = protobuf_21;
>    };
>  
> +  ghidra-extensions = recurseIntoAttrs (callPackage ../tools/security/ghidra/extensions.nix { });

this ensures that the extensions will be indexed in the package list and eg. on search.nixos.org
