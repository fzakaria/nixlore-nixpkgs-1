From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optparse-bash: drop
Date: Thu, 11 Jan 2024 22:34:05 +0000
Message-ID: <279997.rc1449476675@nixpkgs.nixlore.dev>
In-Reply-To: <279997.rc1447142743@nixpkgs.nixlore.dev>
References: <279997@nixpkgs.nixlore.dev> <279997.rc1447142743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279997#discussion_r1449476675
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24443,8 +24443,6 @@ with pkgs;
>      buildPythonPackage buildPythonApplication setuptools pycsdr pydigiham;
>    };
>  
> -  optparse-bash = callPackage ../development/libraries/optparse-bash { };

Addressed.
