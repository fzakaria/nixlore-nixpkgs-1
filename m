From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Sun, 30 Mar 2025 10:20:40 +0000
Message-ID: <354032.rc2020117564@nixpkgs.nixlore.dev>
In-Reply-To: <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2020117564
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/server.md b/nixos/modules/services/networking/netbird/server.md
> @@ -4,39 +4,57 @@ NetBird is a VPN built on top of WireGuard® making it easy to create secure pri
> [...]
>  
> -To fully setup Netbird as a self-hosted server, we need both a Coturn server and an identity provider, the list of supported SSOs and their setup are available [on Netbird's documentation](https://docs.netbird.io/selfhosted/selfhosted-guide#step-3-configure-identity-provider-idp).
> +To fully setup Netbird as a self-hosted server, you need a Coturn or relay server, a netbird-signal server, an identity provider, and
> +a netbird management instance.
> +A list of supported SSOs and their setup are available [on Netbird's documentation](https://docs.netbird.io/selfhosted/selfhosted-guide#step-3-configure-identity-provider-idp).
>  
> -There are quite a few settings that need to be passed to Netbird for it to function, and a minimal config looks like :
> +There are quite a few settings that need to be passed to Netbird for it to function, and a minimal config might look like :

Please use an `:::{.example}` here, that way it will show up in the index of examples.
