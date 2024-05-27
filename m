From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Kernel updates 2024-05-27 (incl 6.10-rc1)
Date: Mon, 27 May 2024 16:44:39 +0000
Message-ID: <315121.r2081267020@nixpkgs.nixlore.dev>
In-Reply-To: <315121@nixpkgs.nixlore.dev>
References: <315121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315121#pullrequestreview-2081267020
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The Rust patch seems already applied for `/nix/store/z4sf9jia1rzqlkpgbx3985glaxk8hy9g-linux-6.10-rc1.drv`:

error log
```
       last 25 log lines:
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |diff --git a/rust/alloc/vec/mod.rs b/rust/alloc/vec/mod.rs
       > |index 220fb9d6f45b3f..0be27fff4554a1 100644
       > |--- a/rust/alloc/vec/mod.rs
       > |+++ b/rust/alloc/vec/mod.rs
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 15 out of 15 hunks ignored
       > patching file rust/kernel/lib.rs
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 2 out of 2 hunks ignored -- saving rejects to file rust/kernel/lib.rs.rej
       > patching file scripts/Makefile.build
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file scripts/Makefile.build.rej
       > patching file scripts/min-tool-version.sh
       > Hunk #1 FAILED at 33.
       > 1 out of 1 hunk FAILED -- saving rejects to file scripts/min-tool-version.sh.rej
       For full logs, run 'nix log /nix/store/2rarf83b3j9202d533i8bdzdspk5hd1a-linux-config-6.10-rc1.drv'.
```
