From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] percona-server_8_0: 8.0.37-29 -> 8.0.39-30, percona-server: 8.4.0-1 -> 8.4.2-2
Date: Fri, 29 Nov 2024 20:16:22 +0000
Message-ID: <359824.c2508581805@nixpkgs.nixlore.dev>
In-Reply-To: <359824@nixpkgs.nixlore.dev>
References: <359824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359824#issuecomment-2508581805
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OOf, the tests don't even evaluate because of e14483d6a67399485876ab51c9726dbd2eb0836a (well, before the merging was flat out broken).

Preparing a quickfix. If the tests are green, I'll merge after that.
