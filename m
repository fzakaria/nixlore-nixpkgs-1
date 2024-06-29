From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Direnv support
Date: Sat, 29 Jun 2024 22:07:39 +0000
Message-ID: <322650.rc1660032445@nixpkgs.nixlore.dev>
In-Reply-To: <322650.rc1656627101@nixpkgs.nixlore.dev>
References: <322650@nixpkgs.nixlore.dev> <322650.rc1656627101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322650#discussion_r1660032445
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.envrc b/.envrc
> @@ -0,0 +1 @@
> +use nix

> Why not add .envrc.private than as well to the code owner list?

Unless I'm missing something, code owners only work when you commit the file to GitHub, which defeats the point of it :P

Anyways, I don't want to say No to this, just that I'm personally not sure about the security impact of it. So I'd say let's go with a more minimal solution without `.private` for now, which we can then still change in a backwards-compatible way later if necessary.
