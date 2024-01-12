From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.astroid: 3.0.1 -> 3.0.2
Date: Fri, 12 Jan 2024 17:21:38 +0000
Message-ID: <280519.c1889681596@nixpkgs.nixlore.dev>
In-Reply-To: <280519@nixpkgs.nixlore.dev>
References: <280519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280519#issuecomment-1889681596
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What issue does the hyothesis change fix? I just built hypothesis on staging, and it didn't even issue a single warning. Note that touching that package means a rebuild of the whole python world, so I'd like to be sure we need it.
