From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio: init at 1.0.18
Date: Sat, 26 Oct 2024 15:38:05 +0000
Message-ID: <351459.c2439624611@nixpkgs.nixlore.dev>
In-Reply-To: <351459@nixpkgs.nixlore.dev>
References: <351459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351459#issuecomment-2439624611
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 351459`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- wealthfolio

----

Build phase with the following error:

       > ERROR: The Cargo.lock file doesn't exist
       >
       > Cargo.lock is needed to make sure that cargoHash/cargoSha256 doesn't change
       > when the registry is updated.
