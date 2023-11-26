From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/forgejo: changelog and migration instructions
Date: Sun, 26 Nov 2023 09:51:55 +0000
Message-ID: <267248.rc1405366045@nixpkgs.nixlore.dev>
In-Reply-To: <267248.rc1405189348@nixpkgs.nixlore.dev>
References: <267248@nixpkgs.nixlore.dev> <267248.rc1405189348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267248#discussion_r1405366045
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.md b/nixos/modules/services/misc/forgejo.md
> @@ -0,0 +1,79 @@
> [...]
> +  user = "gitea";
> +  group = "gitea";
> +  stateDir = "/var/lib/gitea";
> +  database.name = "gitea";
> +  database.user = "gitea";
> +};
> +
> +users.users,gitea = {

Ah, I see this has already been fixed in 8c441fc2a765b.
