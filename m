From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Sun, 30 Mar 2025 10:19:02 +0000
Message-ID: <354032.rc2020117255@nixpkgs.nixlore.dev>
In-Reply-To: <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2020117255
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/server.md b/nixos/modules/services/networking/netbird/server.md
> @@ -4,39 +4,57 @@ NetBird is a VPN built on top of WireGuard® making it easy to create secure pri
> [...]
> +
> +## Proxy {#module-services-netbird-server-proxy}
> +The proxy module sets up a unified nginx proxy in front of your netbird instance.
> +
> +> [!CAUTION]
> +> The proxy module is completely independent from netbird upstream. If you have any problems with it
> +> DO NOT open an issue in any `netbirdio` repositories. Instead open them in `nixos/nixpkgs` and ping the
> +> proxy maintainers.

```suggestion
:::{.warning}
The proxy module is completely independent from netbird upstream.
If you have any problems with it DO NOT open an issue in any `netbirdio` repositories. Instead open them in [`nixos/nixpkgs`](https://github.com/nixos/nixpkgs/issues) and ping the proxy maintainers.
:::
```

We have our own custom admonitions, not GitHub markdown. Please check the Nixpkgs manual for details, I may have remembered the syntax wrong.
