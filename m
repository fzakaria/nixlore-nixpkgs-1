From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Tue, 23 Jul 2024 10:02:51 +0000
Message-ID: <274052.rc1687789554@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r2193539065@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r2193539065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1687789554
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.md b/nixos/modules/services/matrix/draupnir.md
> @@ -0,0 +1,80 @@
> [...]
> +
> +It is recommended to use [Pantalaimon](https://github.com/matrix-org/pantalaimon),
> +so your management room can be encrypted. This also applies if you are looking to moderate an encrypted room.
> +
> +To enable the Pantalaimon E2E Proxy for draupnir, enable
> +[services.draupnir.pantalaimon](#opt-services.draupnir.pantalaimon.enable). This will
> +autoconfigure a new Pantalaimon instance, which will connect to the homeserver
> +set in [services.draupnir.settings.homeserverUrl](#opt-services.draupnir.settings.homeserverUrl) and Draupnir itself

```suggestion
set in [services.draupnir.homeserverUrl](#opt-services.draupnir.homeserverUrl) and Draupnir itself
```
