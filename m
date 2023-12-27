From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensearch-cli: init at 1.2.0
Date: Wed, 27 Dec 2023 09:17:54 +0000
Message-ID: <277065.rc1436871197@nixpkgs.nixlore.dev>
In-Reply-To: <277065@nixpkgs.nixlore.dev>
References: <277065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277065#discussion_r1436871197
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/opensearch/cli.nix b/pkgs/servers/search/opensearch/cli.nix
> @@ -0,0 +1,42 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, installShellFiles
> +, makeWrapper
> +, dart-sass
> +, git

Please cleanup unneeded dependencies
