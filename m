From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Direnv support
Date: Thu, 27 Jun 2024 13:37:47 +0000
Message-ID: <322650.rc1657158043@nixpkgs.nixlore.dev>
In-Reply-To: <322650.rc1656627101@nixpkgs.nixlore.dev>
References: <322650@nixpkgs.nixlore.dev> <322650.rc1656627101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322650#discussion_r1657158043
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.envrc b/.envrc
> @@ -0,0 +1 @@
> +use nix

I guess at least the `shell.nix` is being code owned by the security team, so if somebody does something sketchy they'd be notified. Can't do the same here. Ping @NixOS/security for input
