From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] build-support/go: fix eval of `vendorSha256` accesses
Date: Mon, 04 Mar 2024 14:38:53 +0000
Message-ID: <291787.c1976731378@nixpkgs.nixlore.dev>
In-Reply-To: <291787@nixpkgs.nixlore.dev>
References: <291787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291787#issuecomment-1976731378
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is vendorSha256 not deprecated?
Does the approach here has benefits over using this?

```
nix-repl> telegraf ? vendorSha256
false
nix-repl> telegraf ? vendorHash
true
```
