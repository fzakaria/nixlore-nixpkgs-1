From: "A1029384756" <A1029384756@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The Odin compiler is broken
Date: Tue, 25 Jun 2024 16:44:41 +0000
Message-ID: <322444.c2189442473@nixpkgs.nixlore.dev>
In-Reply-To: <322444@nixpkgs.nixlore.dev>
References: <322444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322444#issuecomment-2189442473
X-GitHub-Login: A1029384756
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@miragearhitect are there more reproduction steps that you can give? i created a minimal `flake.nix` and `main.odin` that pulled in the latest version of Odin, and ran the same code you did (albeit with `Token` defined as an empty struct and `NodeKind` as a u32) and was unable to reproduce on either x86_64-linux or aarch64-darwin
