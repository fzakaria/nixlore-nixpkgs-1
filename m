From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Tue, 13 May 2025 20:35:02 +0000
Message-ID: <406847.rc2087590625@nixpkgs.nixlore.dev>
In-Reply-To: <406847.patch.b0731caa940f@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.patch.b0731caa940f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2087590625
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -8,10 +8,17 @@
>    yarnBuildHook,
>    nix-update-script,
>    extraBuildEnv ? { },
> +  # This package contains serveral sub-applications. This specifies which of them you want to build.
> +  enteApp ? "photos",

Is there a reason why you can only build on sub application at a time? I feel like it might save on resources if one could build a single package containing all of them?
