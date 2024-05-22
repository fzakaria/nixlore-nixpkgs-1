From: "dbalan" <dbalan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awslogs: 0.14.0 -> 0.15.0
Date: Wed, 22 May 2024 22:32:14 +0000
Message-ID: <313396.rc1610744424@nixpkgs.nixlore.dev>
In-Reply-To: <313396.rc1608400879@nixpkgs.nixlore.dev>
References: <313396@nixpkgs.nixlore.dev> <313396.rc1608400879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313396#discussion_r1610744424
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awslogs/default.nix b/pkgs/tools/admin/awslogs/default.nix
> @@ -1,21 +1,21 @@
> [...]
>  }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +python312.pkgs.buildPythonApplication rec {
>    pname = "awslogs";
> -  version = "0.14.0";
> +  version = "0.15.0";
>    format = "setuptools";

@SuperSandro2000 thanks for the review. I've updated the PR with proposed changes.
