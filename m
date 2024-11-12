From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] minetest: 5.9.1 -> 5.10.0, rename to luanti
Date: Tue, 12 Nov 2024 14:30:23 +0000
Message-ID: <355231.c2470690293@nixpkgs.nixlore.dev>
In-Reply-To: <355231@nixpkgs.nixlore.dev>
References: <355231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355231#issuecomment-2470690293
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a breaking change, so let's wait for the 24.11 branch-off before merging.

Since the aliases are in place I don't think we need to wait for the branch-off. I think we should backport the name change anyway. It's a pity this is hitting right during our release freeze but this doesn't touch anything else anyway, right?
