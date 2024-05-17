From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moneydance: restrict supported platforms to linux
Date: Fri, 17 May 2024 09:58:37 +0000
Message-ID: <312409.r2062864203@nixpkgs.nixlore.dev>
In-Reply-To: <312409@nixpkgs.nixlore.dev>
References: <312409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312409#pullrequestreview-2062864203
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

tested
```
NIXPKGS_ALLOW_UNFREE=1 nix-instantiate  -A moneydance --show-trace --argstr system aarch64-darwin
```
does not abort and crash eval.

Reviewed-by: ghost <ghost@users.noreply.github.com>
