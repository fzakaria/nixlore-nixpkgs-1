From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.forgejo{,-lts}: simplify workflow subtest
Date: Thu, 17 Apr 2025 15:52:53 +0000
Message-ID: <398217.c2813403164@nixpkgs.nixlore.dev>
In-Reply-To: <398217@nixpkgs.nixlore.dev>
References: <398217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398217#issuecomment-2813403164
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that #399322 has been merged, this is ready for review :)

@ofborg test forgejo

**Edit** 2025-04-18 (because ofborg's queue is once again huge):
~~~bash
# git fetch upstream pull/398217/merge
# git checkout FETCH_HEAD
# nix-build -A forgejo.tests -A forgejo-lts.tests --system x86_64-linux
/nix/store/rzbssi5grn39s7y39j7v7jmd2jimvdmr-vm-test-run-forgejo-mysql
/nix/store/lg20xbfmjx8lfi27ns64j00klqr2ibcw-vm-test-run-forgejo-postgres
/nix/store/6l74h0l72hhrm7fmnlnj61bz9q2g2c21-vm-test-run-forgejo-sqlite3
/nix/store/rzbssi5grn39s7y39j7v7jmd2jimvdmr-vm-test-run-forgejo-mysql
/nix/store/lg20xbfmjx8lfi27ns64j00klqr2ibcw-vm-test-run-forgejo-postgres
/nix/store/6l74h0l72hhrm7fmnlnj61bz9q2g2c21-vm-test-run-forgejo-sqlite3
~~~
