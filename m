From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311: 3.11.7 -> 3.11.8; python312: 3.12.1 -> 3.12.2
Date: Fri, 23 Feb 2024 18:10:07 +0000
Message-ID: <287090.c1961777088@nixpkgs.nixlore.dev>
In-Reply-To: <287090@nixpkgs.nixlore.dev>
References: <287090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287090#issuecomment-1961777088
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These kinds of errors often come from pytest-asyncio upgrades.

```
>           raise RuntimeError('Event loop is closed')
E           RuntimeError: Event loop is closed
