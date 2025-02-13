From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optinix: 0.1.3 -> 0.1.4
Date: Thu, 13 Feb 2025 09:20:42 +0000
Message-ID: <381645.rc1954125703@nixpkgs.nixlore.dev>
In-Reply-To: <381645.patch.90537073b5ba@nixpkgs.nixlore.dev>
References: <381645@nixpkgs.nixlore.dev> <381645.patch.90537073b5ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381645#discussion_r1954125703
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optinix/package.nix b/pkgs/by-name/op/optinix/package.nix
> @@ -3,19 +3,20 @@
>    fetchFromGitLab,
>    buildGoModule,
>    installShellFiles,
> +  stdenv,

This should go at the top, right after `lib`.
