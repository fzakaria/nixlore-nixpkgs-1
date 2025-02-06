From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.orbax-checkpoint: 0.11.0 -> 0.11.2
Date: Thu, 06 Feb 2025 00:27:54 +0000
Message-ID: <377641.rc1943863340@nixpkgs.nixlore.dev>
In-Reply-To: <377641.rc1943860523@nixpkgs.nixlore.dev>
References: <377641@nixpkgs.nixlore.dev> <377641.rc1943860523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377641#discussion_r1943863340
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
> @@ -56,6 +57,7 @@ buildPythonPackage rec {
>      msgpack
>      nest-asyncio
>      numpy
> +    portpicker

You are right !
Moved it to `nativeBuildInputs`.
