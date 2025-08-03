From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 4.0.8 -> 4.0.10
Date: Sun, 03 Aug 2025 23:19:30 +0000
Message-ID: <419969.c3148767752@nixpkgs.nixlore.dev>
In-Reply-To: <419969@nixpkgs.nixlore.dev>
References: <419969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419969#issuecomment-3148767752
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an important fix in 4.0.10 affecting immutable distros that causes emscripten to fail when installing sysroot https://github.com/emscripten-core/emscripten/pull/24405 Seems to be hard to work around, would be nice to backport this
