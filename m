From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils 2.41 -> 2.42
Date: Mon, 15 Apr 2024 11:18:24 +0000
Message-ID: <304035.c2056583590@nixpkgs.nixlore.dev>
In-Reply-To: <304035@nixpkgs.nixlore.dev>
References: <304035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304035#issuecomment-2056583590
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you rebase the PR by following the instructions in the [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging).

I built a bunch of packages and a couple failed:
- `kexec-tools`: [fix is in upstream](https://git.kernel.org/pub/scm/utils/kernel/kexec/kexec-tools.git/commit/?id=328de8e00e298f00d7ba6b25dc3950147e9642e6) repo and will be included in the next release.
- `python311Packages.curio`: This is a new one. Has already been [reported upstream](https://github.com/dabeaz/curio/issues/368).
