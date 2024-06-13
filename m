From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-language-server: use pnpm.fetchDeps instead of node2nix
Date: Thu, 13 Jun 2024 12:59:40 +0000
Message-ID: <317954.c2165600476@nixpkgs.nixlore.dev>
In-Reply-To: <317954@nixpkgs.nixlore.dev>
References: <317954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317954#issuecomment-2165600476
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken nixvim:
```
       error: Alias bash-language-server is still in node-packages.nix
```
