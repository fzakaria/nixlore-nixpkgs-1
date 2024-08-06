From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-edit: 0-unstable-2024-04-15 -> 1.0.0-alpha.1
Date: Tue, 06 Aug 2024 14:21:41 +0000
Message-ID: <329686.rc1705632521@nixpkgs.nixlore.dev>
In-Reply-To: <329686.rc1705630479@nixpkgs.nixlore.dev>
References: <329686@nixpkgs.nixlore.dev> <329686.rc1705630479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329686#discussion_r1705632521
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
> @@ -21,12 +21,11 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "cosmic-edit";
> -  version = "unstable-2024-03-30";
> -

Did it need to be blank? I see sometimes that it is there and sometimes no? It is in the same {} so I don't think it should be.
