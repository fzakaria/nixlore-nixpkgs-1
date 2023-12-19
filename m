From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable automatic advertise of HTTP/3 protocol support
Date: Tue, 19 Dec 2023 21:04:44 +0000
Message-ID: <275484.rc1431937302@nixpkgs.nixlore.dev>
In-Reply-To: <275484.patch.2fb0b52c5072@nixpkgs.nixlore.dev>
References: <275484@nixpkgs.nixlore.dev> <275484.patch.2fb0b52c5072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275484#discussion_r1431937302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -238,6 +238,8 @@ with lib;
>          Note that HTTP/3 support is experimental and
>          *not* yet recommended for production.
>          Read more at https://quic.nginx.org/
> +        It is also recommended manually add advertise the HTTP/3
> +        availability to the location blocks.

```suggestion
        Note that HTTP/3 support is experimental and *not* yet recommended for production.
        Read more at <https://quic.nginx.org/>.
        It is also recommended manually add advertise the HTTP/3 availability to the location blocks.
```
We don't need to limit ourselves to those very short line lengths to reduce readability. The other lines have long links though.
