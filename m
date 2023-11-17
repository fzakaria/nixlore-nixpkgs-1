From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smlfut: init at 1.1.0
Date: Fri, 17 Nov 2023 23:45:16 +0000
Message-ID: <268106.rc1397996415@nixpkgs.nixlore.dev>
In-Reply-To: <268106@nixpkgs.nixlore.dev>
References: <268106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268106#discussion_r1397996415
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17284,6 +17284,8 @@ with pkgs;
>  
>    smlpkg = callPackage ../tools/package-management/smlpkg { };
>  
> +  smlfut = callPackage ../development/tools/smlfut { };

Consider moving to `pkgs/by-name/sm/smlfut/package.nix` instead.
