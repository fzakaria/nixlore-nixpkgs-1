From: "nathanscully" <nathanscully@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pnpm.configHook` / `npmHooks.npm{Install,Build}Hook`: Support `pnpm-workspace.yaml` projects
Date: Thu, 06 Jun 2024 02:57:53 +0000
Message-ID: <316908.c2151323495@nixpkgs.nixlore.dev>
In-Reply-To: <316908@nixpkgs.nixlore.dev>
References: <316908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316908#issuecomment-2151323495
X-GitHub-Login: nathanscully
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a test for workspaces using the existing tooling and linked it the other week: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2118801278. Repo here: https://github.com/nathanscully/pnpm-monorepo-test/blob/pnpm-nixpkgs/flake.nix - note it probably needs a rebase. 

It's probably non-ideal as its using the inbuilt pnpm filter spread syntax (` pnpm run --filter server... build`) but it does work. Can we get away just documenting that approach for now rather than having to change the tooling to much to get the first PR in?
