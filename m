From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optinix: 0.1.3 -> 0.1.4
Date: Thu, 13 Feb 2025 09:26:57 +0000
Message-ID: <381645.rc1954136170@nixpkgs.nixlore.dev>
In-Reply-To: <381645.rc1954125703@nixpkgs.nixlore.dev>
References: <381645@nixpkgs.nixlore.dev> <381645.rc1954125703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381645#discussion_r1954136170
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optinix/package.nix b/pkgs/by-name/op/optinix/package.nix
> @@ -3,19 +3,20 @@
>    fetchFromGitLab,
>    buildGoModule,
>    installShellFiles,
> +  stdenv,

thanks. done. sorry for the churn
