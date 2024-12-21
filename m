From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authentik: 2024.6.4 -> 2024.12.1
Date: Sat, 21 Dec 2024 12:52:42 +0000
Message-ID: <363930.c2558114135@nixpkgs.nixlore.dev>
In-Reply-To: <363930@nixpkgs.nixlore.dev>
References: <363930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363930#issuecomment-2558114135
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've updated this PR now but I think there is a bug in `prefetch-npm-deps` because even though the lockfile is fine it does not properly cache `unist-util-visit`. Given that the node dependencies are only used at build time anyways, I've used a normal fixed-output derivation for it now.
