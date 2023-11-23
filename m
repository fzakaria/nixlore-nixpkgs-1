From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] addDriverRunpath: init
Date: Thu, 23 Nov 2023 19:14:49 +0000
Message-ID: <269475.rc1403678638@nixpkgs.nixlore.dev>
In-Reply-To: <269475.patch.20f5e3a13745@nixpkgs.nixlore.dev>
References: <269475@nixpkgs.nixlore.dev> <269475.patch.20f5e3a13745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269475#discussion_r1403678638
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -226,6 +226,12 @@ with pkgs;
>  
>    chkservice = callPackage ../tools/admin/chkservice { };
>  
> +  # addHardwareRunpath is the preferred pacakge name, as this enables

package
