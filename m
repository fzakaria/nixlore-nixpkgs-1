From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add initialHashedPasswordFile option
Date: Sun, 01 Mar 2026 04:19:50 +0000
Message-ID: <359104.c3979065358@nixpkgs.nixlore.dev>
In-Reply-To: <359104@nixpkgs.nixlore.dev>
References: <359104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359104#issuecomment-3979065358
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's currently not possible to use agenix for secrets with an immutable filesystem because hashedPasswordFile does not work with mutableUsers = false

Is this still the case?

I use `sops-nix` with an immutable file system, `mutableUsers=false` and a `hashedPasswordFile` managed by `sops`.

Is there something about `agenix` that leads to this PR being required?
