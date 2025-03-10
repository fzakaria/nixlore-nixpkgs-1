From: "nikitax44" <nikitax44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecc-rs: use `set` instead of `prefix` in wrapper
Date: Mon, 10 Mar 2025 17:23:02 +0000
Message-ID: <388749.c2711314541@nixpkgs.nixlore.dev>
In-Reply-To: <388749@nixpkgs.nixlore.dev>
References: <388749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388749#issuecomment-2711314541
X-GitHub-Login: nikitax44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on  04cf22fcf4002cf400d01d33d2012fbeeb198a6b
```
INFO [ecc_rs::bpf_compiler] Compiling bpf object...
Error: Failed to compile

Caused by:
    0: Failed to get bpf sys include
    1: No such file or directory (os error 2)
    2: No such file or directory (os error 2)
```
