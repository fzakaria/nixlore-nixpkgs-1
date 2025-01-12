From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.flaxlib: fix build
Date: Sun, 12 Jan 2025 15:49:49 +0000
Message-ID: <373159.rc1912480585@nixpkgs.nixlore.dev>
In-Reply-To: <373159.patch.fb4974c5ed69@nixpkgs.nixlore.dev>
References: <373159@nixpkgs.nixlore.dev> <373159.patch.fb4974c5ed69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373159#discussion_r1912480585
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flaxlib/default.nix b/pkgs/development/python-modules/flaxlib/default.nix
> @@ -49,6 +49,10 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  env = {
> +    PYO3_USE_ABI3_FORWARD_COMPATIBILITY = true;

Maybe add a link to upstream issue?
