From: "Some1and2-XC" <Some1and2-XC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-analyzer: does not find symbols from rust stdlib
Date: Thu, 18 Sep 2025 06:38:13 +0000
Message-ID: <386155.c3305629928@nixpkgs.nixlore.dev>
In-Reply-To: <386155@nixpkgs.nixlore.dev>
References: <386155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386155#issuecomment-3305629928
X-GitHub-Login: Some1and2-XC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be resolved by installing rustup and running `rustup component add rust-src`. I hadn't had rustup installed because cargo seemed to be good enough for compiling at the very least.

In re-reading the documentation that I've gone over, I feel as though from [the rust wiki](https://nixos.wiki/wiki/Rust), the top option for getting things working should include installing rustup as this would have been avoided. Maybe just adding rustup to the build inputs from the **Installing via nixpkgs** section or something.

The **Neovim Completion** section should very explicitly mention this requirement as well in my opinion.
