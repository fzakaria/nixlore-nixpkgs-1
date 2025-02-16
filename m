From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: fix pg_config --libdir
Date: Sun, 16 Feb 2025 11:26:27 +0000
Message-ID: <382380.rc1957303186@nixpkgs.nixlore.dev>
In-Reply-To: <382380.rc1957192999@nixpkgs.nixlore.dev>
References: <382380@nixpkgs.nixlore.dev> <382380.rc1957192999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382380#discussion_r1957303186
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
> @@ -12,6 +12,7 @@
>    # build dependencies
>    bison,
>    flex,
> +  makeWrapper,

Fair enough. My comment was not a blocker so, feel free to implement what you prefer.
