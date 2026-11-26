From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Thu, 26 Nov 2026 13:02:38 +0000
Message-ID: <405028.rc4708722807@nixpkgs.nixlore.dev>
In-Reply-To: <405028.patch.8e15605fd2a5@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.patch.8e15605fd2a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r4708722807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yoctopuce/default.nix b/pkgs/development/python-modules/yoctopuce/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +}:
> +let
> +  pname = "yoctopuce";
> +  version = "2.1.12413";
> +in
> +buildPythonPackage {
> +  inherit pname version;
> +  pyproject = true;

By now we support finalAttrs, so this is no longer necessary
