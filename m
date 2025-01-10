From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport staging-24.11] treewide: handle *Phases variables __structuredAttrs-agnostically (round 2)
Date: Fri, 10 Jan 2025 15:49:17 +0000
Message-ID: <372688.c2583015204@nixpkgs.nixlore.dev>
In-Reply-To: <372688@nixpkgs.nixlore.dev>
References: <372688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372688#issuecomment-2583015204
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm backporting this to help future backports of executable-wrapping fixes based on `__structuredAttrs = true;` and uses `wrapGAppsHook` or `wrapQtAppsHook`.
