From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: disable aarch64-linux failing test
Date: Fri, 04 Jul 2025 17:09:11 +0000
Message-ID: <422352.c3036899761@nixpkgs.nixlore.dev>
In-Reply-To: <422352@nixpkgs.nixlore.dev>
References: <422352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422352#issuecomment-3036899761
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something doesn't make sense here.
I would understand if aarch64-linux would fail after the redis update if there is something that differs from x86_64-linux, but I did build and ran redis after making the above commit.
How does it fail on x86_64-linux now when it didn't before and how does it fail when locally it works.
Does hydra differ somehow from a normal pc?
Like... I don't understand how this is possible.

Also:
wolfgangwalther said about removing this disabled test in the next release because of some commit
How can one know that the above problem won't happen again by doing so if building locally is not a way to verify it?
