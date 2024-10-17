From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 8.0.3 -> 9.0.0
Date: Thu, 17 Oct 2024 12:31:53 +0000
Message-ID: <346873.c2419416288@nixpkgs.nixlore.dev>
In-Reply-To: <346873@nixpkgs.nixlore.dev>
References: <346873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346873#issuecomment-2419416288
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86
```
❯ nix-build -A forgejo.passthru.tests
/nix/store/2jhzm4xz4rma5f311lbj6f99airhbxmc-vm-test-run-forgejo-mysql
/nix/store/jmkmpjgy4rwbcdqj1l7n5pb7pd8wznyf-vm-test-run-forgejo-postgres
/nix/store/jdsycjwm2pn7y6af90z87h7bf6p1llpr-vm-test-run-forgejo-sqlite3
```
