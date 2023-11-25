From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/forgejo: changelog and migration instructions
Date: Sat, 25 Nov 2023 18:02:50 +0000
Message-ID: <267248.rc1405189348@nixpkgs.nixlore.dev>
In-Reply-To: <267248.patch.0e75aa8304a3@nixpkgs.nixlore.dev>
References: <267248@nixpkgs.nixlore.dev> <267248.patch.0e75aa8304a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267248#discussion_r1405189348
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

```suggestion
users.users.gitea = {
```
