From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 8.10.1 -> 8.11.0
Date: Mon, 27 Jan 2025 19:58:11 +0000
Message-ID: <353968.c2616767052@nixpkgs.nixlore.dev>
In-Reply-To: <353968@nixpkgs.nixlore.dev>
References: <353968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353968#issuecomment-2616767052
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have _no_ idea why this is, but it's quite repeatable: c55530f978aa fails to build `nixStatic`, and ca614aa53a45ba40146e3698715ddaa15b5e6397 (its parent) builds it successfully.

The failure mode is:

```
make: /nix/store/k451in7mfax06rbh8z1mv8734ismkgr1-bash-5.2p37/bin/bash: Argument list too long
```

This must have tipped something over the line?!
