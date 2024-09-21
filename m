From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onioncircuits: 0.7 -> 0.8.1
Date: Sat, 21 Sep 2024 14:59:45 +0000
Message-ID: <343478.r2319820235@nixpkgs.nixlore.dev>
In-Reply-To: <343478@nixpkgs.nixlore.dev>
References: <343478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343478#pullrequestreview-2319820235
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks you for your contribution. I could confirm building onioncircuits v0.8.1 on my aarch64-darwin machine. Would you check if you can build it on *-darwin, and remove a broken flag?

https://github.com/nagy/nixpkgs/commit/cd3c25616d603598d32430e30ae676f93959f6bd
(The broken flag is added by this commit.)
