From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 1.21.11-1 -> 7.0.0
Date: Tue, 23 Apr 2024 20:37:39 +0000
Message-ID: <306341.c2073403716@nixpkgs.nixlore.dev>
In-Reply-To: <306341@nixpkgs.nixlore.dev>
References: <306341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306341#issuecomment-2073403716
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, I would prefer if we could drop that `nix-fmt` rfc commit, since it's planned to do that treewide, which has the advantage of being added to `.git-blame-ignore-revs`
