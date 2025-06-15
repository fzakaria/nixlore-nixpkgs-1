From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chromadb: fixes
Date: Sun, 15 Jun 2025 06:16:59 +0000
Message-ID: <412528.rc2147453407@nixpkgs.nixlore.dev>
In-Reply-To: <412528.rc2147382146@nixpkgs.nixlore.dev>
References: <412528@nixpkgs.nixlore.dev> <412528.rc2147382146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412528#discussion_r2147453407
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2458,6 +2458,8 @@ self: super: with self; {
>  
>    chromadb = callPackage ../development/python-modules/chromadb { };
>  
> +  chromadb_0 = callPackage ../development/python-modules/chromadb/0.nix { };

Sorry. I knew that this should be avoided, but could be done when necessary. It seemed legit in this case.
Is there a reference describing what would be qualified as an "exceptional case"?
