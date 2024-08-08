From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] home-assistant: 2024.7.4 -> 2024.8.0
Date: Thu, 08 Aug 2024 12:10:37 +0000
Message-ID: <333095.c2275666625@nixpkgs.nixlore.dev>
In-Reply-To: <333095@nixpkgs.nixlore.dev>
References: <333095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333095#issuecomment-2275666625
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file https://github.com/home-assistant/core/blob/2024.8.0/homeassistant/bootstrap.py#L142 specifies some integrations we might want to always add the dependencies for. What do you think?
I'm coming across this because of messages like
```
WARNING  MainThread aiohttp_fast_zlib:__init__.py:39 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
```
