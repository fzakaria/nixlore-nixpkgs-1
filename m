From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Tue, 06 Feb 2024 18:03:20 +0000
Message-ID: <286172.rc1480347442@nixpkgs.nixlore.dev>
In-Reply-To: <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev> <286172.patch.91d9c159da33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#discussion_r1480347442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -234,17 +293,29 @@ in {
> [...]
> +            Enabled for the main instance listener, unless it is configured with a UNIX domain socket path.
> +          '';
>            example = false;
>            description = lib.mdDoc ''
>              Whether to enable TLS on the listener socket.
> +
> +            ::: {.note}
> +              This option will be ignored for UNIX domain sockets.

```suggestion
            ::: {.note}
              This option will be ignored for UNIX domain sockets.
            :::
```
