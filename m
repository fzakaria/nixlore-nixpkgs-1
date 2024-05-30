From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/misc: support old and new path-info output structure
Date: Thu, 30 May 2024 13:12:12 +0000
Message-ID: <315857.c2139527747@nixpkgs.nixlore.dev>
In-Reply-To: <315857@nixpkgs.nixlore.dev>
References: <315857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315857#issuecomment-2139527747
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we are beyond a point where we can no longer reasonable treat these commands as experimental. Even if it doesn't break in nixpkgs, it will still break other users, since these commands have been cooking for too long in an "experimental" state.

This command has been present since Nix 2.0 and was added to the NixOS misc tests during the Nix 2.0 bump PR (<https://github.com/NixOS/nixpkgs/pull/34636/files#diff-5eb2258233433ba8710976a266f30f16a70d92c633d36706072a095f91dc50a9R38>)

I'm just providing context, though, so I won't make any comment either way about whether it's appropriate the command was later made "experimental" when that ability was added (like the `nix repl` command) or whether it should be removed from the test until the command is "stabilized"
