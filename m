From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1
Date: Sun, 23 Feb 2025 18:18:28 +0000
Message-ID: <384329.c2677028368@nixpkgs.nixlore.dev>
In-Reply-To: <384329@nixpkgs.nixlore.dev>
References: <384329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329#issuecomment-2677028368
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and added two comments with references to the upstream PRs I created for the two substitutions

Awesome, thanks for submitting those. If either merge before this one, you _could_ use [`fetchpatch2`](https://nixos.org/manual/nixpkgs/unstable/#fetchpatch) to fetch the patch instead of implementing it in nixpkgs. Although this isn't a big deal either way.
