From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.wxpython: rename from wxPython_4_2
Date: Sun, 07 Jan 2024 15:32:36 +0000
Message-ID: <279359.c1880091130@nixpkgs.nixlore.dev>
In-Reply-To: <279359@nixpkgs.nixlore.dev>
References: <279359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279359#issuecomment-1880091130
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We used to mave multiple versions in parallel, I'm not sure if that was due to lazyness or for compat reasons. I'm okay with `wxpython` for now, we can split it into versioned attributes at a later point, if it becomes necessary.
