From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cloudinit: Enable cross compiling for cloudinit
Date: Sat, 14 Dec 2024 11:43:54 +0000
Message-ID: <364509.rc1885041797@nixpkgs.nixlore.dev>
In-Reply-To: <364509.patch.663702a8a366@nixpkgs.nixlore.dev>
References: <364509@nixpkgs.nixlore.dev> <364509.patch.663702a8a366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364509#discussion_r1885041797
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rpds-py/default.nix b/pkgs/development/python-modules/rpds-py/default.nix
> @@ -35,6 +36,7 @@ buildPythonPackage rec {
>      rustPlatform.maturinBuildHook
>      cargo
>      rustc
> +    python3

I don't think this is right, there should already be a specific python interpreter in `nativeBuildInputs`
