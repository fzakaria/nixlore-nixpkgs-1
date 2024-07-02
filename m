From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh_{hpn,gssapi}: add backported security fix patches
Date: Tue, 02 Jul 2024 11:41:25 +0000
Message-ID: <323768.c2202926285@nixpkgs.nixlore.dev>
In-Reply-To: <323768@nixpkgs.nixlore.dev>
References: <323768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323768#issuecomment-2202926285
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the need for these patches on OpenSSH 9.8p1? The patches claim to be backports, so I'd have thought they'd only be needed for earlier releases that don't have the full upstream fixes.

That is, why is it necessary to have both this change _and_ #323753?
