From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Sun, 29 Oct 2023 09:14:09 +0000
Message-ID: <264126.c1784042952@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-1784042952
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this is much appreciated! 

Just a heads-up: I disabled Singular docbuilding on darwin last year because it was hanging and I didn't have a machine to debug it on. I would expect this to cause a Sage test failure or two, but don't worry about it if it doesn't cause test failures.
