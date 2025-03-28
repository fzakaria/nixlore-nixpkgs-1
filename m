From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.grug-far-nvim: init at 20250304
Date: Fri, 28 Mar 2025 23:52:37 +0000
Message-ID: <387099.c2762879403@nixpkgs.nixlore.dev>
In-Reply-To: <387099@nixpkgs.nixlore.dev>
References: <387099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387099#issuecomment-2762879403
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it works for x86-linux. There must be some different behavior on darwin where neovim server doesn't get started correctly. Maybe the path to the socket changes ? If that's the case it means the tests are not tested on darwin and so we are not going to run more tests than upstream, I can just disable the tests on darwin.

yeah, we can disable them, for now.
