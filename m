From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Wed, 15 Jan 2025 20:46:21 +0000
Message-ID: <374132.rc1917313311@nixpkgs.nixlore.dev>
In-Reply-To: <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r1917313311
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/vencloud.md b/nixos/modules/services/web-servers/vencloud.md
> @@ -0,0 +1,7 @@
> +# Vencord {#module-services-vencord}
> +[Vencloud](https://github.com/vencord/vencloud) is a service that provides Cloud-Syncing to [vencord](https://github.com/Vendicated/Vencord).
> +
> +
> +## Basic Usage {#module-services-vencord-basic-usage}
> +
> +VenCloud is exclusively configured through it's [settings](#opt-services.vencloud.settings) using enviroment virables as configuation. [Check out the enviroment example for more settings](https://github.com/Vencord/Vencloud/blob/main/.env.example).

```suggestion
Vencloud is exclusively configured through it's [settings](#opt-services.vencloud.settings), using environment variables as configuration. [Check out the .env file example for more settings](https://github.com/Vencord/Vencloud/blob/main/.env.example).
```
