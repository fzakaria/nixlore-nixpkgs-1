From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Fri, 26 Jul 2024 16:19:28 +0000
Message-ID: <328422.c2253086418@nixpkgs.nixlore.dev>
In-Reply-To: <328422@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#issuecomment-2253086418
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, shucks. I'm currently awaiting upstream's response to [another pair of PRs that should solve the `-lm` problem](https://github.com/mpeg5/xevd/pull/70) but I don't expect that to fix the build for aarch64-linux.

I'll move this back to draft until I have more info.
