From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-language-server: use pnpm.fetchDeps instead of node2nix
Date: Thu, 13 Jun 2024 09:12:44 +0000
Message-ID: <317954.c2165082025@nixpkgs.nixlore.dev>
In-Reply-To: <317954@nixpkgs.nixlore.dev>
References: <317954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317954#issuecomment-2165082025
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aish weird! It didn't fail like that when I opened the PR. Apparently this was a symptom of using the wrong pnpm version to generate `pnpmDeps`. Now I tested it locally, rebased onto latest `master`, and it worked for me.
