From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper: 20230918 -> 20231106
Date: Mon, 06 Nov 2023 14:43:46 +0000
Message-ID: <265840.c1794988790@nixpkgs.nixlore.dev>
In-Reply-To: <265840@nixpkgs.nixlore.dev>
References: <265840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265840#issuecomment-1794988790
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think tests are worthwhile for things that people depend on. Booting a VM to run a command however seems overkill, so you could instead provide that in `passthru.tests` on the package.
