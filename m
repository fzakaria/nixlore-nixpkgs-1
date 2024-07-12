From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Fri, 12 Jul 2024 07:00:41 +0000
Message-ID: <318712.rc1675408039@nixpkgs.nixlore.dev>
In-Reply-To: <318712.rc1644952477@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.rc1644952477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1675408039
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitignore b/.gitignore
> @@ -7,6 +7,7 @@
>  .idea/
>  .nixos-test-history
>  .vscode/
> +.helix/

I would add that this shouldn't be part of this PR and added into the user global's `.gitignore` file.
