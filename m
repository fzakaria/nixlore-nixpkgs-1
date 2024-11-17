From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qsv: 0.131.1 -> 0.138.0, build simplification
Date: Sun, 17 Nov 2024 20:33:33 +0000
Message-ID: <356504.c2481541411@nixpkgs.nixlore.dev>
In-Reply-To: <356504@nixpkgs.nixlore.dev>
References: <356504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356504#issuecomment-2481541411
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to use [arboard](https://github.com/1Password/arboard) for it's clipboard, which is made for X11 and thus won't work on darwin. I'll add it as a disabled test on darwin
