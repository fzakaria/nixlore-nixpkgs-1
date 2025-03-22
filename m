From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-about: 0.6.6 -> 0.7.1
Date: Sat, 22 Mar 2025 23:39:13 +0000
Message-ID: <392011.c2745916614@nixpkgs.nixlore.dev>
In-Reply-To: <392011@nixpkgs.nixlore.dev>
References: <392011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392011#issuecomment-2745916614
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this might've broken zed-editor

Indeed:
```
Executing cargoBuildHook
Installing cargo-about@^0.6...
error: could not find `cargo-about` in registry `crates-io` with version `^0.6`
```
