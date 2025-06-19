From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] forgejo: 11.0.1 -> 11.0.2
Date: Thu, 19 Jun 2025 15:23:40 +0000
Message-ID: <418172.c2988481295@nixpkgs.nixlore.dev>
In-Reply-To: <418172@nixpkgs.nixlore.dev>
References: <418172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418172#issuecomment-2988481295
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~bash
# nix-build -A forgejo.tests --system aarch64-linux
/nix/store/y8zcpxa6aypprckqk8k2jawy07wwyvdm-vm-test-run-forgejo-mysql
/nix/store/gap6hax6kn2xjlnqybjvdmyfia4giqpy-vm-test-run-forgejo-postgres
/nix/store/j41dj28hjq4ccmsxp1yr66836a70by7q-vm-test-run-forgejo-sqlite3

# nix-build -A forgejo.tests --system x86_64-linux
/nix/store/sv7n2abgbdl9g5dpsrk08n56r0zznxf0-vm-test-run-forgejo-mysql
/nix/store/x238a18frvmwh6bappcfly71mqwz0k2l-vm-test-run-forgejo-postgres
/nix/store/qzm8yqn4dk9l50v8y32f88vlbb08hpw3-vm-test-run-forgejo-sqlite3
~~~
