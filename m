From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-cli
Date: Wed, 13 Aug 2025 23:11:40 +0000
Message-ID: <339576.c3186107367@nixpkgs.nixlore.dev>
In-Reply-To: <339576@nixpkgs.nixlore.dev>
References: <339576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339576#issuecomment-3186107367
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i haven't been able to get the derivation to work though unfortunately

Upstream's lock file is broken. For example, `apps/cli/node_modules/open` is missing `resolved` and `integrity`: https://github.com/bitwarden/clients/blob/cli-v2025.7.0/package-lock.json#L268-L282
It might be a good idea to open an upstream issue about that.
