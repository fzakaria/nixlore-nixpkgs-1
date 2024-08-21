From: "pdeva" <pdeva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rustc: 1.80.0 -> 1.80.1, add zlib dependency on Darwin
Date: Wed, 21 Aug 2024 02:26:25 +0000
Message-ID: <333387.c2300305705@nixpkgs.nixlore.dev>
In-Reply-To: <333387@nixpkgs.nixlore.dev>
References: <333387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333387#issuecomment-2300305705
X-GitHub-Login: pdeva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is the output when installing cargo from rustup outside of nix:


```
$ which cargo
/Users/pdeva/.cargo/bin/cargo

$ cargo version
cargo 1.80.1 (376290515 2024-07-16)

```
