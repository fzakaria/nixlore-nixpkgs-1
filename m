From: "RobbieBuxton" <RobbieBuxton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Tue, 23 Jan 2024 00:33:23 +0000
Message-ID: <279927.rc1462589220@nixpkgs.nixlore.dev>
In-Reply-To: <279927.rc1462576859@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev> <279927.rc1462576859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#discussion_r1462589220
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/face-recognition/default.nix b/pkgs/development/python-modules/face-recognition/default.nix
> @@ -36,6 +36,9 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  # Disable tests
> +  doCheck = false;

I can still add it, I probably should put a reference to the issue as well, might help someone else who comes across it.
