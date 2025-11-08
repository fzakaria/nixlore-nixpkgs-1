From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Sat, 08 Nov 2025 17:57:30 +0000
Message-ID: <363209.c3506757786@nixpkgs.nixlore.dev>
In-Reply-To: <363209@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#issuecomment-3506757786
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh and you probably need to target this PR against the new-ish `staging-nixos` branch to bundle it together with kernel update. Makes hydra load more manageable.

Ah, yes. I don't think that branch existed when I created this PR, but I'll re-target now.
