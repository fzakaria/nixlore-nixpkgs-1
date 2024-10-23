From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Wed, 23 Oct 2024 22:23:36 +0000
Message-ID: <350751.r2390757510@nixpkgs.nixlore.dev>
In-Reply-To: <350751@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#pullrequestreview-2390757510
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ofborg failed because you forgot to change `pnpmWorkspace` in `pnpmDeps`.

Also would you mind splitting up your first commit? It contains many formatting changes that makes the diff a bit hard to read.

Edit: eval fails for some other reason too
