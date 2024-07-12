From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Fri, 12 Jul 2024 07:03:09 +0000
Message-ID: <318712.rc1675410430@nixpkgs.nixlore.dev>
In-Reply-To: <318712.rc1644952477@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.rc1644952477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1675410430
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

I think it's reasonable to have this, esp. since we also have it for other editors like .idea, .vscode, etc... but yes I agree it would have been more transparent if we moved it into a separate pr.
