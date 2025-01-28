From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: fix placeholder values in sunshine.desktop
Date: Tue, 28 Jan 2025 22:50:47 +0000
Message-ID: <377071.c2620215831@nixpkgs.nixlore.dev>
In-Reply-To: <377071@nixpkgs.nixlore.dev>
References: <377071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377071#issuecomment-2620215831
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a valid comment about home-manager (or maybe even just non-NixOS) based installations -- this path may end up being something like `/etc/profiles/per-user/<username>/share` instead of `/run/current-system/sw/share`. Not saying that it's necessarily a deal-breaker to do it as-is because this is a pretty fringe link in the base case, and agree it may be better than a store path, but replacing with `/run/current-system` may make this link not work if someone just adds `sunshine` to home-manager `packages`.
