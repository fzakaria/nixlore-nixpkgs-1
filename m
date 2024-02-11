From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Sun, 11 Feb 2024 23:23:52 +0000
Message-ID: <264087.rc1485687128@nixpkgs.nixlore.dev>
In-Reply-To: <264087.rc1485680348@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.rc1485680348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1485687128
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
> @@ -26,6 +28,28 @@
>  , pytestCheckHook
>  }:
>  
> +let
> +  paaCerts = stdenvNoCC.mkDerivation {
> +    name = "matter-server-paa-certificates";

Thanks for pointing this out, I had to search what the difference between pname and name is, but I think I understand now.
