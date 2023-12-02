From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.elaborate: fix passing `rust` (more)
Date: Sat, 02 Dec 2023 16:57:35 +0000
Message-ID: <271707.c1837202284@nixpkgs.nixlore.dev>
In-Reply-To: <271707@nixpkgs.nixlore.dev>
References: <271707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271707#issuecomment-1837202284
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding whether they pass `rust.config` or `rustc.config` if they setup cross compilation.

If they pass `rustc.config`, everything is fine.  If they pass `rust.config`, they'd have to have started doing that since 2023-11-16, when it made it into master.

Which out-of-tree things do you think we should be checking?
