From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 06:02:51 +0000
Message-ID: <311836.rc1600989904@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.d9c9da5d6596@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.d9c9da5d6596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1600989904
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/make-rules.nix b/pkgs/os-specific/bsd/netbsd/pkgs/make-rules.nix
> @@ -0,0 +1,75 @@
> [...]
> +  bsdSetupHook,
> +  netbsdSetupHook,
> +  rsync,
> +}:
> +
> +mkDerivation {
> +  path = "share/mk";
> +  sha256 = "0w9x77cfnm6zwy40slradzi0ip9gz80x6lk7pvnlxzsr2m5ra5sy";

does this hash need to be here?
