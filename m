From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.aiohttp: 3.8.6 -> 3.9.1
Date: Tue, 21 Nov 2023 22:35:37 +0000
Message-ID: <268935.c1821808307@nixpkgs.nixlore.dev>
In-Reply-To: <268935@nixpkgs.nixlore.dev>
References: <268935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268935#issuecomment-1821808307
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pyproject.toml
26:    "aiohttp==3.9.0;python_version>='3.12'",
27:    "aiohttp==3.8.5;python_version<'3.12'",
```
I don't think we're ready for Python 3.12 just yet, but I might take a peek soon.
