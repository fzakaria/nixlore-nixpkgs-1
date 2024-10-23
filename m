From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: multiple workspaces; better pnpmInstallFlags
Date: Wed, 23 Oct 2024 22:52:31 +0000
Message-ID: <350751.c2433677921@nixpkgs.nixlore.dev>
In-Reply-To: <350751@nixpkgs.nixlore.dev>
References: <350751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350751#issuecomment-2433677921
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ofborg failed because you forgot to change `pnpmWorkspace` in `pnpmDeps`.
> 
> Also would you mind splitting up your first commit? It contains many formatting changes that makes the diff a bit hard to read.
> 
> Edit: eval fails for some other reason too

The formatting changes come from the `throwIf` call being added, should I do a commit with just that and then a reformat commit after?
