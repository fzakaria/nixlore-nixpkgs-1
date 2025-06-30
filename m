From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Mon, 30 Jun 2025 08:58:31 +0000
Message-ID: <411958.rc2174576902@nixpkgs.nixlore.dev>
In-Reply-To: <411958.rc2174363188@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.rc2174363188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2174576902
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/18.nix b/pkgs/servers/sql/postgresql/18.nix
> @@ -0,0 +1,15 @@
> +{ self, ... }@args:
> +self.lib.warn "PostgreSQL 18 is currently in beta" (

[`f8270e2` (#411958)](https://github.com/NixOS/nixpkgs/pull/411958/commits/f8270e235df24bc7d559b5c4dbfcf499c894eb22)
