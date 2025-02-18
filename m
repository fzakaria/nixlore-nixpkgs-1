From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.blosc2: make torch tests optional, enabled by default
Date: Tue, 18 Feb 2025 22:15:02 +0000
Message-ID: <383173.rc1960667724@nixpkgs.nixlore.dev>
In-Reply-To: <383173.rc1960615260@nixpkgs.nixlore.dev>
References: <383173@nixpkgs.nixlore.dev> <383173.rc1960615260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383173#discussion_r1960667724
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blosc2/default.nix b/pkgs/development/python-modules/blosc2/default.nix
> @@ -68,7 +70,7 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      psutil
>      pytestCheckHook
> -  ];
> +  ] ++ lib.optional runTorchTests torch;

done
