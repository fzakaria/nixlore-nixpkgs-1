From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: configurable blocksize
Date: Thu, 29 May 2025 11:53:39 +0000
Message-ID: <411966.rc2113795036@nixpkgs.nixlore.dev>
In-Reply-To: <411966.rc2113351625@nixpkgs.nixlore.dev>
References: <411966@nixpkgs.nixlore.dev> <411966.rc2113351625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411966#discussion_r2113795036
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -49,6 +49,10 @@ let
>        stdenvNoCC,
>        testers,
>  
> +      # Block size
> +      blockSizeKb ? null,
> +      walBlockSizeKb ? null,

That's smart and makes sense :+1:
