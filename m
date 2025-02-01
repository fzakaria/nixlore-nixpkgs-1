From: "neio4" <neio4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waytrogen: 0.6.3 -> 0.6.7
Date: Sat, 01 Feb 2025 21:40:06 +0000
Message-ID: <378630.r2588413995@nixpkgs.nixlore.dev>
In-Reply-To: <378630@nixpkgs.nixlore.dev>
References: <378630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378630#pullrequestreview-2588413995
X-GitHub-Login: neio4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
[nix-shell:~/.cache/nixpkgs-review/pr-378630-2]$ waytrogen 
thread 'main' panicked at src/main.rs:125:46:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
This release of waytrogen is broken as far as I can tell
