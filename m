From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-24.11] forgejo-lts: 7.0.14 -> 7.0.15, forgejo: 11.0.0 -> 11.0.1
Date: Sat, 03 May 2025 14:50:10 +0000
Message-ID: <403920.c2848659230@nixpkgs.nixlore.dev>
In-Reply-To: <403920@nixpkgs.nixlore.dev>
References: <403920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403920#issuecomment-2848659230
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~bash
# nix-build -A forgejo.tests -A forgejo-lts.tests --system x86_64-linux
/nix/store/i29z0s0q0f45qyzdn5x7y4x7mpg9i0zg-vm-test-run-forgejo-mysql
/nix/store/8dw4ayqq9xzd9g9ffn25fpwzl2ny6pm9-vm-test-run-forgejo-postgres
/nix/store/7vkym8nlnj3ngagnlzh2zrqyfd13xkc1-vm-test-run-forgejo-sqlite3
/nix/store/dc6048wq8yim89lwknjwhlk56ycwc5vg-vm-test-run-forgejo-mysql
/nix/store/0irzfhjxvrscf9imxjdlq2flp2yj2598-vm-test-run-forgejo-postgres
/nix/store/83cdw11d31n565643wa0v2jm0ndcy4j5-vm-test-run-forgejo-sqlite3

# nix-build -A forgejo.tests -A forgejo-lts.tests --system aarch64-linux
/nix/store/mybw9xaxckrsrpjcfd8xwkhl3y6mrrgd-vm-test-run-forgejo-mysql
/nix/store/qby1pwyg29fzlbwai7wg4z9xpzpkqhxj-vm-test-run-forgejo-postgres
/nix/store/x7ldqbdw9vbxa1yayypbg0np1amm1dhq-vm-test-run-forgejo-sqlite3
/nix/store/gv9gsbdf2lxpjjrkrfh28ly07b5vbj6d-vm-test-run-forgejo-mysql
/nix/store/rgb8mmvmjsf0ngynrl1f6lvwax42np8b-vm-test-run-forgejo-postgres
/nix/store/fa161wqvhwplwzs8wca49gdv1rfylq2h-vm-test-run-forgejo-sqlite3
~~~

- #403689
