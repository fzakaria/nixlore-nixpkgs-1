From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] forgejo: 10.0.2 -> 10.0.3
Date: Tue, 25 Mar 2025 18:23:02 +0000
Message-ID: <393156.c2752165295@nixpkgs.nixlore.dev>
In-Reply-To: <393156@nixpkgs.nixlore.dev>
References: <393156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393156#issuecomment-2752165295
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
# nix-build -A forgejo.tests --system x86_64-linux
/nix/store/gx83rnazx3jb1bw3n1bxjkhiayzwwhay-vm-test-run-forgejo-mysql
/nix/store/d48fk5slfdh7746p364iii62sfcgrd48-vm-test-run-forgejo-postgres
/nix/store/s8hzs6a3i14n3j1wzvls3rkjpczbwgsh-vm-test-run-forgejo-sqlite3

# nix-build -A forgejo.tests --system aarch64-linux
/nix/store/li438mq3lk68bdc1aq8jvsa4722bw939-vm-test-run-forgejo-mysql
/nix/store/xa8csppkmf0843kqvpa1qsa92x2cjr31-vm-test-run-forgejo-postgres
/nix/store/hw0b79sbyik2x8cz403kk053g3jlai1j-vm-test-run-forgejo-sqlite3
```
