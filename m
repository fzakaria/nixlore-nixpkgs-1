From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bashdb: 5.0-1.1.2 -> 5.2-1.1.2
Date: Tue, 30 Jul 2024 14:18:34 +0000
Message-ID: <331015.rc1697054331@nixpkgs.nixlore.dev>
In-Reply-To: <331015.patch.81e7cde24e05@nixpkgs.nixlore.dev>
References: <331015@nixpkgs.nixlore.dev> <331015.patch.81e7cde24e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331015#discussion_r1697054331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/bashdb/default.nix b/pkgs/development/tools/misc/bashdb/default.nix
> @@ -1,43 +1,50 @@
> [...]
>  
> +  buildInputs = [
> +    bashInteractive
> +    perl
> +    texi2html
> +  ];
> +
> +  # NOTE: disabled because of failing tests

We can't easily disabled a few failing tests?
