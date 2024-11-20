From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Wed, 20 Nov 2024 20:22:52 +0000
Message-ID: <326699.c2489475508@nixpkgs.nixlore.dev>
In-Reply-To: <326699@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#issuecomment-2489475508
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is not passing on my machine, It misreads `!` as `?`:

```python
>>> machine.get_screen_text()
'examples/renderer/debug-text\n\nN ol\n\nHello world?\n\nThis i1is some debuyg text.\n\nIt can be scaled.\n\nThis only does ASCII chars.\n\nSo this laughing emoJgi won’ t draw:\n\nS\n\ne\n\n[V\n\n21 3|4\n\nY E ] T\n\nHER™\n\x0c'
```
