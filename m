From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl: 2.4.10 -> 2.4.11
Date: Sat, 30 Nov 2024 22:17:33 +0000
Message-ID: <360320.c2509402005@nixpkgs.nixlore.dev>
In-Reply-To: <360320@nixpkgs.nixlore.dev>
References: <360320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360320#issuecomment-2509402005
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only drawback is that CI builds on staging are not always informative. You are probably right about branch-off, I don't keep track of that (staging has lower Hydra priority though, so in terms of contention it's still nicer).

But yeah, I guess hitting a 1000 rebuilds and keeping the `master` habits would not be nice, so let's switch now.
