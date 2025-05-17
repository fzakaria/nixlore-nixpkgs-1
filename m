From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mold 2.39 segfault on darwin
Date: Sat, 17 May 2025 16:11:12 +0000
Message-ID: <407674.c2888475388@nixpkgs.nixlore.dev>
In-Reply-To: <407674@nixpkgs.nixlore.dev>
References: <407674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407674#issuecomment-2888475388
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I didn't mention all the things I've tried, but upgrading `tbb` to `2022.1` and using the exact same flags are homebrew didn't work. I don't think it's anything to do with how mold is built. All the packages that use `tbb_2022_0` are marked broken or fail to build on darwin, so I think the issue is in the `tbb_2022_0` derivation itself, or stdenv.
