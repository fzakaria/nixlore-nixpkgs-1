From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 07 May 2024 06:50:47 +0000
Message-ID: <307833.rc1591898888@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.eb5f1e64f306@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.eb5f1e64f306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1591898888
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -116,10 +119,12 @@ buildPythonPackage rec {
>        opensubdiv
>        ptex
>        tbb
> +      materialx

Can you move this before `opencolorio`?
