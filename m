From: "cpick" <cpick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpf-linker: 0.9.5 -> 0.9.10, and add an option to use Rust LLVM instead of system LLVM
Date: Fri, 05 Jul 2024 17:34:52 +0000
Message-ID: <292566.c2211195019@nixpkgs.nixlore.dev>
In-Reply-To: <292566@nixpkgs.nixlore.dev>
References: <292566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292566#issuecomment-2211195019
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using the build from [my pull request](https://github.com/NixOS/nixpkgs/pull/324671) which builds `bpf-compiler` 0.9.10 against llvm 18 with rust nightly-2024-07-02 and it's been working well.
