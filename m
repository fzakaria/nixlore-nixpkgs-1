From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awatcher: init at 0.3.0
Date: Wed, 03 Jul 2024 19:04:41 +0000
Message-ID: <287858.r2157165733@nixpkgs.nixlore.dev>
In-Reply-To: <287858@nixpkgs.nixlore.dev>
References: <287858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287858#pullrequestreview-2157165733
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build at the moment.

Logs:
```log
┏━ 1 Errors: 
┃ error: builder for '/nix/store/jzgzci4wq56a3hpbl4zlbxjhcdjq1fpc-awatcher-0.2.7.drv' failed with exit code 1;
┃        last 25 log lines:
┃        > >  "proc-macro2",
┃        > >  "quote",
┃        > 4647,4648c4528,4529
┃        > <  "proc-macro2 1.0.82",
┃        > <  "quote 1.0.36",
┃        > ---
┃        > >  "proc-macro2",
┃        > >  "quote",
┃        > 4659,4660c4540,4541
┃        > <  "proc-macro2 1.0.82",
┃        > <  "quote 1.0.36",
┃        > ---
┃        > >  "proc-macro2",
┃        > >  "quote",
┃        >
┃        > ERROR: cargoHash or cargoSha256 is out of date
┃        >
┃        > Cargo.lock is not the same in /build/cargo-vendor-dir
┃        >
┃        > To fix the issue:
┃        > 1. Set cargoHash/cargoSha256 to an empty string: `cargoHash = "";`
┃        > 2. Build the derivation and wait for it to fail with a hash mismatch
┃        > 3. Copy the "got: sha256-..." value back into the cargoHash field
┃        >    You should have: cargoHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";
┃        >
┃        For full logs, run 'nix log /nix/store/jzgzci4wq56a3hpbl4zlbxjhcdjq1fpc-awatcher-0.2.7.drv'.
┣━ Dependency Graph:
┃ ⚠ awatcher-0.2.7 failed with exit code 1 after ⏱ 2s in patchPhase
```
