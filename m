From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weasis: hardcode jre to jdk23 to fully encapsulate package
Date: Wed, 30 Apr 2025 07:26:51 +0000
Message-ID: <398479.rc2068049445@nixpkgs.nixlore.dev>
In-Reply-To: <398479.patch.4aac9783f773@nixpkgs.nixlore.dev>
References: <398479@nixpkgs.nixlore.dev> <398479.patch.4aac9783f773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398479#discussion_r2068049445
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weasis/package.nix b/pkgs/by-name/we/weasis/package.nix
> @@ -2,7 +2,7 @@
>    lib,
>    stdenv,
>    fetchzip,
> -  jre,
> +  jdk23,

@TomaSajt Can you let me know if this change is valid?
