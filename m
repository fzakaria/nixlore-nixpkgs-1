From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] forgejo: 7.0.9 -> 7.0.10
Date: Tue, 29 Oct 2024 14:06:08 +0000
Message-ID: <351932.r2402023401@nixpkgs.nixlore.dev>
In-Reply-To: <351932@nixpkgs.nixlore.dev>
References: <351932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351932#pullrequestreview-2402023401
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The commit message is technically missing the

> Release Notes: https://codeberg.org/forgejo/forgejo/milestone/8286

bit, but that's okay.
No need to fix and force push that now.
Just something I wanted to point out, for the sake of acknowledging part of the failing backport CI check.

Builds on `x86_64-linux`:
```bash
# nix-build -A forgejo.tests
/nix/store/zapcwj2ylg18kdkmy3br3md4qkzv1h3j-vm-test-run-forgejo-mysql
/nix/store/jd2lmv7pan59vyxr56cnh9r2h0jv02wh-vm-test-run-forgejo-postgres
/nix/store/jm0y4nkr95n3kf7drfb12dim98dkwdy8-vm-test-run-forgejo-sqlite3
```

thanks :)

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
