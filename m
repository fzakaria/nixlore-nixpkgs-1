From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-ament-build: init at 0.1.9
Date: Tue, 15 Apr 2025 10:12:57 +0000
Message-ID: <398799.c2804545165@nixpkgs.nixlore.dev>
In-Reply-To: <398799@nixpkgs.nixlore.dev>
References: <398799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398799#issuecomment-2804545165
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can package from the original repo and submit just the generated Cargo.lock in Nixpkgs, and then replace `cargoHash = ...` with
```nix
cargoLock.lockFile = ./Cargo.lock;
```
