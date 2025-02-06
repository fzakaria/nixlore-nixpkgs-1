From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emilua: 0.11.1 -> 0.11.4
Date: Thu, 06 Feb 2025 00:51:21 +0000
Message-ID: <379682.c2638360938@nixpkgs.nixlore.dev>
In-Reply-To: <379682@nixpkgs.nixlore.dev>
References: <379682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379682#issuecomment-2638360938
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of emilua tests failing with failures like this:

```
Expected (LINE 1):
	false
Got:
	Main fiber from VM 0x1 panicked: 'C++ exception'
```

This looks like a broken release.
