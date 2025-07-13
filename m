From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Sun, 13 Jul 2025 00:04:10 +0000
Message-ID: <422076.rc2203029222@nixpkgs.nixlore.dev>
In-Reply-To: <422076.patch.2d0a48912550@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.patch.2d0a48912550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2203029222
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/webserver.nix b/nixos/tests/acme/webserver.nix
> @@ -2,7 +2,7 @@
>    serverName,
>    group,
>    baseModule,
> -  domain ? "example.test",
> +  domain,

Why remove the default here?
