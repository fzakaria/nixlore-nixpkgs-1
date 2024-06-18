From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Tue, 18 Jun 2024 19:34:12 +0000
Message-ID: <318712.rc1644952477@nixpkgs.nixlore.dev>
In-Reply-To: <318712.patch.9cd5b7a85dbe@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.patch.9cd5b7a85dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1644952477
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitignore b/.gitignore
> @@ -7,6 +7,7 @@
>  .idea/
>  .nixos-test-history
>  .vscode/
> +.helix/

maybe extract this into a separate pr so we can just merge it and don't have to worry about it here :)
