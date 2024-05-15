From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Wed, 15 May 2024 13:11:21 +0000
Message-ID: <290715.c2112480449@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2112480449
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [`pnpm server --lock --store-dir "${pnpmDeps?}" start`](https://pnpm.io/cli/server)

Are you talking about some kind of a development setup? Were you define in a `flake.nix` or a `shell.nix` a `pnpmDeps` using `fetchPnpmDeps`? I'm not sure I understand correctly.
