From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] duckdb: add maintainer; fix: cross, cmake install dirs; remove update script
Date: Tue, 11 Jun 2024 14:07:02 +0000
Message-ID: <319030.rc1634959153@nixpkgs.nixlore.dev>
In-Reply-To: <319030.patch.6c7130a2e767@nixpkgs.nixlore.dev>
References: <319030@nixpkgs.nixlore.dev> <319030.patch.6c7130a2e767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319030#discussion_r1634959153
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
> @@ -1,56 +1,82 @@
> [...]
> +, git
>  , cmake
>  , ninja
>  , openssl
> -, openjdk11
>  , python3
>  , unixODBC
> -, withJdbc ? false

Any particular reason to remove the JDBC-related flags?
