From: "pdeva" <pdeva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rustc: 1.80.0 -> 1.80.1, add zlib dependency on Darwin
Date: Tue, 20 Aug 2024 14:45:23 +0000
Message-ID: <333387.c2299041305@nixpkgs.nixlore.dev>
In-Reply-To: <333387@nixpkgs.nixlore.dev>
References: <333387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333387#issuecomment-2299041305
X-GitHub-Login: pdeva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for some reason, even though the package says version `1.80.1` cargo itself thinks `1.80.0` is installed:

```
pdeva@code-pdeva → which cargo
/nix/store/jav6m86f97cpj1l5d3waqhq1yz837pxp-cargo-1.80.1/bin/cargo

pdeva@code-pdeva → cargo --version
cargo 1.80.0 (376290515 2024-07-16)
```
