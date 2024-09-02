From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protobuf: protobuf_25 -> protobuf_28
Date: Mon, 02 Sep 2024 12:33:24 +0000
Message-ID: <338885.c2324653315@nixpkgs.nixlore.dev>
In-Reply-To: <338885@nixpkgs.nixlore.dev>
References: <338885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338885#issuecomment-2324653315
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`protobuf.tests` build fine on all four major platforms.

```
gaetan in 🌐 cuda in nixpkgs on  protobuf28 [$] 
❯ nix-build -A protobuf.tests --system x86_64-linux
/nix/store/41d62gsd7xl78pj11qlfp9k909d6f88d-grpc-1.62.1
/nix/store/bykqlv0bjv0zyzywwhz68pp55nkp0r9p-python3.12-protobuf-5.28.0

gaetan in 🌐 cuda in nixpkgs on  protobuf28 [$] 
❯ nix-build -A protobuf.tests --system aarch64-linux
/nix/store/2kxcwsp93b5p1hzg8g3rg16y75q09lq8-grpc-1.62.1
/nix/store/swi04sfdifiq9fykblzlfi9ddkc4dz4d-python3.12-protobuf-5.28.0

gaetan in 🌐 cuda in nixpkgs on  protobuf28 [$] 
❯ nix-build -A protobuf.tests --system x86_64-darwin
/nix/store/lnqpvjb3iw65j7m9axmg9isyjzfimhzp-grpc-1.62.1
/nix/store/sbgqsvpwfv7lif778prczj7s723gnq78-python3.12-protobuf-5.28.0

gaetan in 🌐 cuda in nixpkgs on  protobuf28 [$] 
❯ nix-build -A protobuf.tests --system aarch64-darwin
/nix/store/ylqxhwxjazxdzxql0ir5lp2v0wbwfvfb-grpc-1.62.1
/nix/store/0wrpqgp58nrbmzvipqddq0c6pj2b3gcd-python3.12-protobuf-5.28.0
```
