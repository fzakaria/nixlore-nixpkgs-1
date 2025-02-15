From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/nginx: not "before" ACME certs using DNS validation"
Date: Sat, 15 Feb 2025 22:27:55 +0000
Message-ID: <382401.c2661129954@nixpkgs.nixlore.dev>
In-Reply-To: <382401@nixpkgs.nixlore.dev>
References: <382401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382401#issuecomment-2661129954
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably best to also revert the change in the other webservers (apache and caddy).  
Related PR is https://github.com/NixOS/nixpkgs/pull/336412
