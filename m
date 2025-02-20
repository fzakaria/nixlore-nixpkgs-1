From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Thu, 20 Feb 2025 16:01:35 +0000
Message-ID: <351647.rc1963866877@nixpkgs.nixlore.dev>
In-Reply-To: <351647.patch.70469150c9d5@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev> <351647.patch.70469150c9d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#discussion_r1963866877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xppen/generic.nix b/pkgs/applications/misc/xppen/generic.nix
> @@ -0,0 +1,68 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchzip {
> +    extension = "tar.gz";
> +    inherit url hash;

We should set a filename
