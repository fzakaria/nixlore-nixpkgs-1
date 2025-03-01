From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: imsprog 1.4.5
Date: Sat, 01 Mar 2025 21:56:52 +0000
Message-ID: <381650.c2692438376@nixpkgs.nixlore.dev>
In-Reply-To: <381650@nixpkgs.nixlore.dev>
References: <381650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381650#issuecomment-2692438376
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream might have force-pushed tags or something. The current `1.5.1` version on master after https://github.com/NixOS/nixpkgs/pull/383935 seems to have the correct hash.

```
nix-build -A imsprog.src
nix-build -A imsprog.src --check
```
