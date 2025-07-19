From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Sat, 19 Jul 2025 23:04:44 +0000
Message-ID: <425068.c3092619766@nixpkgs.nixlore.dev>
In-Reply-To: <425068@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#issuecomment-3092619766
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is fine not to backport, because we've delayed the deprecation warning. No warning will occur until this current cycle becomes the oldest supported version.

If we were introducing the warning sooner, _then_ I would expect a backport. However, that would raise questions about backporting breaking changes to an already released version.
