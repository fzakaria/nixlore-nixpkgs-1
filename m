From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: migrate to pkgs/by-name
Date: Mon, 09 Jun 2025 15:10:15 +0000
Message-ID: <415070.rc2135911166@nixpkgs.nixlore.dev>
In-Reply-To: <415070.rc2135898858@nixpkgs.nixlore.dev>
References: <415070@nixpkgs.nixlore.dev> <415070.rc2135898858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415070#discussion_r2135911166
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/command-not-found/package.nix b/pkgs/by-name/co/command-not-found/package.nix
> @@ -0,0 +1,27 @@
> +{
> +  replaceVarsWith,
> +  perl,
> +  dbPath ? null,
> +}:
> +replaceVarsWith rec {

Perhaps my idea to use `passthru.dbPath` was not the best, better ask on Matrix about it?
