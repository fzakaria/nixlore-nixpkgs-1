From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fschat: fix build
Date: Sun, 11 Feb 2024 22:03:53 +0000
Message-ID: <288121.c1937887285@nixpkgs.nixlore.dev>
In-Reply-To: <288121@nixpkgs.nixlore.dev>
References: <288121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288121#issuecomment-1937887285
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm doubtful that this works, because pydantic 2.0 is a rewrite.

Instead, please bump to today's version, which luckily dropped the pin!

https://github.com/lm-sys/FastChat/blame/main/pyproject.toml#L17
