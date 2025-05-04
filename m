From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oakctl: init at 0.2.12
Date: Sun, 04 May 2025 00:54:01 +0000
Message-ID: <403889.c2848887192@nixpkgs.nixlore.dev>
In-Reply-To: <403889@nixpkgs.nixlore.dev>
References: <403889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403889#issuecomment-2848887192
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nicolas-goudry thanks for review!

Implemented the fixes but now it does not build for darwin.

Seems the issue is the version check, if I install it without and call it I get the version.
```
Did not find version 0.2.12 in the output of the command /nix/store/pgww0hsl86n792qb663zkgidvixf172w-oakctl-0.2.12/bin/oakctl version
thread 'main' panicked at cli/src/bin/oakctl/main.rs:47:18:
Failed to create data directory: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
