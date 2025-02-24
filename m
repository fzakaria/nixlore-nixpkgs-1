From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prefect: init at 3.2.7
Date: Mon, 24 Feb 2025 01:39:16 +0000
Message-ID: <384484.rc1966971351@nixpkgs.nixlore.dev>
In-Reply-To: <384484.patch.18233063318d@nixpkgs.nixlore.dev>
References: <384484@nixpkgs.nixlore.dev> <384484.patch.18233063318d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384484#discussion_r1966971351
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prefect/package.nix b/pkgs/by-name/pr/prefect/package.nix
> @@ -0,0 +1,162 @@
> +{
> +  lib,
> +  python3,

You should use python3Packages here.
