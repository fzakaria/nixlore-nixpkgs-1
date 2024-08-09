From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.05] forgejo: 7.0.6 -> 7.0.7
Date: Fri, 09 Aug 2024 20:13:59 +0000
Message-ID: <333477.c2278674528@nixpkgs.nixlore.dev>
In-Reply-To: <333477@nixpkgs.nixlore.dev>
References: <333477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333477#issuecomment-2278674528
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

❯ nix-build -A forgejo.passthru.tests --argstr system aarch64-linux
/nix/store/gxkmzvh2dh5xzfybfnrp4xpw2ps12zyj-vm-test-run-forgejo-mysql
/nix/store/h1xqvbjf5whaihwb9l052sdsn6sc9g68-vm-test-run-forgejo-postgres
/nix/store/dcly6006n7lj5ffqqg5z7x0bb4br20wi-vm-test-run-forgejo-sqlite3
