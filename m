From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Direnv support
Date: Thu, 27 Jun 2024 07:44:19 +0000
Message-ID: <322650.rc1656631914@nixpkgs.nixlore.dev>
In-Reply-To: <322650.rc1656627101@nixpkgs.nixlore.dev>
References: <322650@nixpkgs.nixlore.dev> <322650.rc1656627101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322650#discussion_r1656631914
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.envrc b/.envrc
> @@ -0,0 +1 @@
> +use nix

This seems a bit more flexible than restricting the choice to dotenv, where one could only add hardcode static secrets.
