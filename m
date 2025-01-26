From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-server: fix cross build
Date: Sun, 26 Jan 2025 22:05:11 +0000
Message-ID: <376982.c2614609226@nixpkgs.nixlore.dev>
In-Reply-To: <376982@nixpkgs.nixlore.dev>
References: <376982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376982#issuecomment-2614609226
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `seafile-admin` on master is broken (uses an incompatible version of python), even before this PR

That script isn't used by the module and really shouldn't be used manually either. Maybe it should be removed to avoid confusion.
