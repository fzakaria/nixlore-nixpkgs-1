From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ffmpeg-headless: uplift
Date: Sat, 23 Nov 2024 17:52:14 +0000
Message-ID: <354952.c2495558260@nixpkgs.nixlore.dev>
In-Reply-To: <354952@nixpkgs.nixlore.dev>
References: <354952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354952#issuecomment-2495558260
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official mpv binaries don’t support it, and Debian and Fedora don’t ship support, so I’m not sure how widespread that expectation is. They’re quite elaborate sequencer instruction files rather than “audio” files per se; I expect that tracker enthusiasts mostly used specialized players for the task. I worry about [exploits like this](https://scarybeastsecurity.blogspot.com/2016/11/0day-exploit-compromising-linux-desktop.html) when turning on obscure formats by default.

Looks like they put out [a lot of security updates](https://lib.openmpt.org/libopenmpt/news/), but at least we seem to be keeping on top of them.
