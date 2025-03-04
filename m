From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yek: 0.16.0 -> 0.21.0
Date: Tue, 04 Mar 2025 09:52:07 +0000
Message-ID: <380294.c2696876148@nixpkgs.nixlore.dev>
In-Reply-To: <380294@nixpkgs.nixlore.dev>
References: <380294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380294#issuecomment-2696876148
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the aarch64-build fails, it also seems to be the case on hydra: [hydra.nixos.org/build/290725707](https://hydra.nixos.org/build/290725707). Could you look into it?

I'm not familiar with how aarch64 is built, I'm able to cross-compile with `nix build --expr 'with import <nixpkgs> { crossSystem = { config = "aarch64-unknown-linux-gnu"; }; }; callPackage ./package.nix {}'` without error. How can I reproduce the issue ?
