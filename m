From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litmusctl: init at 1.5.0
Date: Fri, 10 May 2024 15:50:06 +0000
Message-ID: <309817.rc1596923521@nixpkgs.nixlore.dev>
In-Reply-To: <309817.rc1592633839@nixpkgs.nixlore.dev>
References: <309817@nixpkgs.nixlore.dev> <309817.rc1592633839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309817#discussion_r1596923521
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/litmusctl/package.nix b/pkgs/by-name/li/litmusctl/package.nix
> @@ -0,0 +1,44 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, installShellFiles
> +, kubectl
> +, lib
> +,

still here :/
