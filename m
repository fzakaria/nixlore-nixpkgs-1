From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Thu, 27 Feb 2025 12:43:27 +0000
Message-ID: <344300.rc1973512196@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1973512196
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,269 @@
> [...]
> +```
> +
> +### Start migrated Immich installation {#module-immich-migrating-from-docker-compose-starting}
> +
> +Now that we prepared the database as well as the media location, we can finally start Immich and its other components:
> +
> +```console
> +# systemctl start immich-server.service immich-machine-learning.service

```suggestion
# systemctl start system-immich.slice
```
