From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxwitness-client: init at 6.0.3.40736
Date: Wed, 02 Jul 2025 12:19:41 +0000
Message-ID: <421568.rc2179909452@nixpkgs.nixlore.dev>
In-Reply-To: <421568.patch.c7526f423c8b@nixpkgs.nixlore.dev>
References: <421568@nixpkgs.nixlore.dev> <421568.patch.c7526f423c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421568#discussion_r2179909452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nx/nxwitness-client/package.nix b/pkgs/by-name/nx/nxwitness-client/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  xcbutilrenderutil,
> +  xcbutilwm,
> +}:
> +let
> +  version = "6.0.3";
> +  build = "40736";
> +
> +  libxml2_13 = libxml2.overrideAttrs rec {

I think we just yesterday added knownVulnerabilities to this version https://github.com/NixOS/nixpkgs/blob/e6ff9e9481fdb7877f3be5991d3f583d4fad3bbf/pkgs/applications/networking/remote/citrix-workspace/generic.nix#L93-L104
