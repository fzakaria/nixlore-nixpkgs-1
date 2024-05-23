From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: fix tailscale ssh
Date: Thu, 23 May 2024 12:23:17 +0000
Message-ID: <311176.c2126975961@nixpkgs.nixlore.dev>
In-Reply-To: <311176@nixpkgs.nixlore.dev>
References: <311176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311176#issuecomment-2126975961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the other breakage was because a years old commit got reverted and that PR shouldn't have been merged in the first place and didn't receive a proper review from a maintainer.

We cannot realistically test everything, hence we always need to rely a bit on nixos-unstable to discover some issues.

I think we should just merge this and move forward and then we are at the stable point again.
