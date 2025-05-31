From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: facebook/pyrefly
Date: Sat, 31 May 2025 20:15:24 +0000
Message-ID: <412559.c2925688456@nixpkgs.nixlore.dev>
In-Reply-To: <412559@nixpkgs.nixlore.dev>
References: <412559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412559#issuecomment-2925688456
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you want to place the `Cargo.lock` file in the root, not only inside `pyrefly`. That, however, fails to build with a stable channel of Rust, which means we'll have to resort to [using other toolchains](https://nixos.org/manual/nixpkgs/stable/#using-community-maintained-rust-toolchains).
