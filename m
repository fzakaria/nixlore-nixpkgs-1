From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.botocore: 1.33.6 -> 1.34.49, python311Packages.s3transfer: 0.8.2 -> 0.10.0, python311Packages.boto3: 1.33.6 -> 1.34.49
Date: Sat, 24 Feb 2024 16:09:21 +0000
Message-ID: <291110.rc1501608200@nixpkgs.nixlore.dev>
In-Reply-To: <291110.patch.e7dc1e1d91ea@nixpkgs.nixlore.dev>
References: <291110@nixpkgs.nixlore.dev> <291110.patch.e7dc1e1d91ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291110#discussion_r1501608200
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
> @@ -29,7 +32,7 @@ buildPythonPackage rec {
>      jmespath
>      s3transfer
>    ];
> -
> +core --commit --b

Some merge artifacts?
