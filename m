From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: fix cross build
Date: Wed, 14 May 2025 20:43:53 +0000
Message-ID: <397033.c2881517681@nixpkgs.nixlore.dev>
In-Reply-To: <397033@nixpkgs.nixlore.dev>
References: <397033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397033#issuecomment-2881517681
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that instead of `riscv64-unknown-linux-gnu` I should specify `riscv64gc-unknown-linux-gnu` (an actually [supported target by rustc](https://doc.rust-lang.org/nightly/rustc/platform-support.html)). Though I don't know where I would get that name from.
