From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-on-whales: mark as broken on pydantic_1
Date: Sun, 23 Feb 2025 00:46:23 +0000
Message-ID: <384360.c2676473784@nixpkgs.nixlore.dev>
In-Reply-To: <384360@nixpkgs.nixlore.dev>
References: <384360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384360#issuecomment-2676473784
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python-on-whales` is a test only dependency of `aiohttp` (the only in-tree consumer of it), we might as well drop it.
