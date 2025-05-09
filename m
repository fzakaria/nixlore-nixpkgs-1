From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: improve local peer authentication with default map
Date: Fri, 09 May 2025 09:05:06 +0000
Message-ID: <404315.rc2081262099@nixpkgs.nixlore.dev>
In-Reply-To: <404315.rc2077803356@nixpkgs.nixlore.dev>
References: <404315@nixpkgs.nixlore.dev> <404315.rc2077803356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404315#discussion_r2081262099
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -676,12 +683,19 @@ in
>        (mkBefore "# Generated file; do not edit!")
>        (mkAfter ''
>          # default value of services.postgresql.authentication
> -        local all all              peer
> +        local all all              peer map=nixos

What implications would `all` have?
