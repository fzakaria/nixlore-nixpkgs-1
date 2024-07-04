From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 7.0.4 -> 7.0.5
Date: Thu, 04 Jul 2024 14:32:08 +0000
Message-ID: <324497.c2209135816@nixpkgs.nixlore.dev>
In-Reply-To: <324497@nixpkgs.nixlore.dev>
References: <324497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324497#issuecomment-2209135816
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

❯ nix-build -A forgejo.passthru.tests --argstr system aarch64-linux
/nix/store/icy4n8nfxbn7m978l4qkl2hzz3bw8zmm-vm-test-run-forgejo-mysql
/nix/store/ryhv2v4ybq8566j5h53y1hqxxdrs55sf-vm-test-run-forgejo-postgres
/nix/store/5z632wcjrz424ywcg0a739a65i7gjwkc-vm-test-run-forgejo-sqlite3
