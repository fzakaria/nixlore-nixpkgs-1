From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smlfut: init at 1.1.0
Date: Sat, 18 Nov 2023 08:33:57 +0000
Message-ID: <268106.rc1398154201@nixpkgs.nixlore.dev>
In-Reply-To: <268106.rc1397996415@nixpkgs.nixlore.dev>
References: <268106@nixpkgs.nixlore.dev> <268106.rc1397996415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268106#discussion_r1398154201
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17284,6 +17284,8 @@ with pkgs;
>  
>    smlpkg = callPackage ../tools/package-management/smlpkg { };
>  
> +  smlfut = callPackage ../development/tools/smlfut { };

Done.  I take it this is new best practice?  Fine by me; the old categories often seemed contrived anyway.
