From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.12.4-alpha
Date: Fri, 03 May 2024 03:37:15 +0000
Message-ID: <302886.rc1588634770@nixpkgs.nixlore.dev>
In-Reply-To: <302886.patch.0a7ab11fd91a@nixpkgs.nixlore.dev>
References: <302886@nixpkgs.nixlore.dev> <302886.patch.0a7ab11fd91a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302886#discussion_r1588634770
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lightning-terminal/default.nix b/pkgs/applications/blockchains/lightning-terminal/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  gnumake ? pkgs.gnumake,
> +  go ? pkgs.go,
> +  git ? pkgs.git,
> +  stdenv ? pkgs.stdenv,
> +  mkYarnPackage ? pkgs.mkYarnPackage,
> +  fixup_yarn_lock ? pkgs.fixup_yarn_lock,
> +  buildGoModule ? pkgs.buildGoModule
> +}:

Is there a reason to set them like this? For most package, we can just import by name and not have to check and qualify
