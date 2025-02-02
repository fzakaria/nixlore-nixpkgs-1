From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waytrogen: 0.6.3 -> 0.6.7
Date: Sun, 02 Feb 2025 08:03:10 +0000
Message-ID: <378630.c2629288936@nixpkgs.nixlore.dev>
In-Reply-To: <378630@nixpkgs.nixlore.dev>
References: <378630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378630#issuecomment-2629288936
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-378630-2]$ waytrogen 
> thread 'main' panicked at src/main.rs:125:46:
> called `Option::unwrap()` on a `None` value
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> ```
> 
> This release of waytrogen is broken as far as I can tell

Works just fine
