From: "aware70" <aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: init at 0.4.8
Date: Sun, 27 Oct 2024 21:47:06 +0000
Message-ID: <316266.rc1818188841@nixpkgs.nixlore.dev>
In-Reply-To: <316266.rc1817930864@nixpkgs.nixlore.dev>
References: <316266@nixpkgs.nixlore.dev> <316266.rc1817930864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316266#discussion_r1818188841
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3854,6 +3854,8 @@ with pkgs;
>  
>    supergfxctl = callPackage ../applications/system/supergfxctl { };
>  
> +  supercell-wx = qt6.callPackage ../applications/science/meteorology/supercell-wx { };

Moved to `pkgs/by-name` and updated `qt6` references.
