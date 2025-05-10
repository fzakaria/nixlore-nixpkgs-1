From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ruby-3.3.8 cross (x86_64-linux -> aarch64-linux)
Date: Sat, 10 May 2025 07:21:57 +0000
Message-ID: <405767.c2868573425@nixpkgs.nixlore.dev>
In-Reply-To: <405767@nixpkgs.nixlore.dev>
References: <405767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405767#issuecomment-2868573425
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is very likely the cross configuration is not passed to rustc: `yjit/target/release/libyjit.a` is the path to the native artifact
