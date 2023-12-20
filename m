From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo,rustc: 1.74.0 -> 1.74.1
Date: Wed, 20 Dec 2023 22:18:25 +0000
Message-ID: <272969.c1865218588@nixpkgs.nixlore.dev>
In-Reply-To: <272969@nixpkgs.nixlore.dev>
References: <272969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272969#issuecomment-1865218588
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [rust-lang/rust#117976](https://github.com/rust-lang/rust/issues/117976)
> 
> This update fixes a breaking bug in rustc that causes internal compiler errors on previously valid, stable code. I am currently unable to build some of my projects with 1.74.0.

I've had the same experience - I couldn't compile the Asahi GPU drivers (in Rust)
