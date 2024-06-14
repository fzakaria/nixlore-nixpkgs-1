From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Fri, 14 Jun 2024 22:42:45 +0000
Message-ID: <319516.rc1640416033@nixpkgs.nixlore.dev>
In-Reply-To: <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev> <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#discussion_r1640416033
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wstunnel/package.nix b/pkgs/by-name/ws/wstunnel/package.nix
> @@ -3,30 +3,46 @@
> [...]
> +      exit 1
> +    fi
> +    runHook postInstallCheck
> +  '';
> +
>    meta = {
> -    description = "Tunneling program over websocket protocol";
> +    description = "Tunnel all your traffic over Websocket or HTTP2 - Bypass firewalls/DPI";

Since we're moving `meta` around anyway

```suggestion
    changelog = "https://github.com/erebe/wstunnel/releases/tag/v${version}";
    description = "Tunnel all your traffic over Websocket or HTTP2 - Bypass firewalls/DPI";
```
