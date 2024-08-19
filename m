From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] phosh: 0.39.0 -> 0.41.0, feedbackd: 0.2.0 -> 0.4.1, squeekboard: 1.38.0 -> 1.41.0, gmobile: init at 0.2.1
Date: Mon, 19 Aug 2024 07:51:46 +0000
Message-ID: <329938.c2295895981@nixpkgs.nixlore.dev>
In-Reply-To: <329938@nixpkgs.nixlore.dev>
References: <329938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329938#issuecomment-2295895981
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I remove `doCheck = true` in `pkgs/applications/misc/feedbackd/default.nix`, it no longer compiles:
```
Run-time dependency umockdev-1.0 found: NO (tried pkgconfig)

tests/meson.build:3:15: ERROR: Dependency "umockdev-1.0" not found, tried pkgconfig
```
Is that expected?
