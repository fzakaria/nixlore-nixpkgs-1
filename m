From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.7.0 -> 0.7.1
Date: Fri, 08 Nov 2024 12:47:51 +0000
Message-ID: <354419.r2423718704@nixpkgs.nixlore.dev>
In-Reply-To: <354419@nixpkgs.nixlore.dev>
References: <354419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354419#pullrequestreview-2423718704
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As `tuic` simply didn't update the version in their `Cargo.toml`: LGTM :+1: 

Unrelated:
Can't we use `Cargo.lock` from upstream?
```nix
  lockFile = "${src}/Cargo.lock";
```

Reviewed-by: zi3m5f <zi3m5f@users.noreply.github.com>
