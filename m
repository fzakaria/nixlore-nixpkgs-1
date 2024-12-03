From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] qsv: 0.131.1 -> 0.138.0, build simplification
Date: Tue, 03 Dec 2024 21:49:51 +0000
Message-ID: <361116.c2515621469@nixpkgs.nixlore.dev>
In-Reply-To: <361116@nixpkgs.nixlore.dev>
References: <361116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361116#issuecomment-2515621469
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It says:

```
       > ERROR: The Cargo.lock contains git dependencies
       >
       > This is currently not supported in the fixed-output derivation fetcher.
       > Use cargoLock.lockFile / importCargoLock instead.
```
