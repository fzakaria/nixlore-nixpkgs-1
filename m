From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustlings: init at 6.2.0
Date: Wed, 14 Aug 2024 15:21:27 +0000
Message-ID: <334610.c2289100771@nixpkgs.nixlore.dev>
In-Reply-To: <334610@nixpkgs.nixlore.dev>
References: <334610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334610#issuecomment-2289100771
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... looks like `rustlings` needs `cargo` (and `rust` obviously). Should that be included as part of this package?
```
[nix-shell:~/.cache/nixpkgs-review/pr-334610-1]$ rustlings init
Error: Initialization failed

Caused by:
    0: Failed to run the command `cargo locate-project …`
       Did you already install Rust?
       Try running `cargo --version` to diagnose the problem.
    1: No such file or directory (os error 2)
```
