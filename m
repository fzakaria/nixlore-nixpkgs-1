From: "kjkent" <kjkent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixpkgs.config.allowUnfree = true` noop after rebuild when `nix.channel.enable = false`
Date: Thu, 05 Dec 2024 20:21:37 +0000
Message-ID: <356209.c2521317278@nixpkgs.nixlore.dev>
In-Reply-To: <356209@nixpkgs.nixlore.dev>
References: <356209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356209#issuecomment-2521317278
X-GitHub-Login: kjkent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My question is: if a is intended to be temporary and b is not intended to cover the installed system, and c involves non-declarative config outside of the flake, what is the correct way to set this option so it applies to the built system?

@SuperSandro2000 sorry to nudge you; any thoughts?
