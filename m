From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Tue, 24 Sep 2024 22:06:10 +0000
Message-ID: <344300.rc1774146790@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1774146790
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,265 @@
> [...]
> +until you have confirmed that your new installation works.
> +
> +### Configure Immich NixOS module {#module-immich-migrating-from-docker-compose-configure}
> +
> +You can now enable Immich in your NixOS configuration as described in
> +[Configuring](#module-immich-configuring).
> +
> +After building and switching to your new configuration, you should

```suggestion
After building and switching to the new configuration, you should
```
