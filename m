From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] topiary: 0.3.0 -> 0.5.1
Date: Wed, 18 Dec 2024 13:14:36 +0000
Message-ID: <359145.c2551294386@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2551294386
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, apparently this architecture is configurable, but most probably it is little-endian. Would you mind checking, with eg.
```
python -c 'import sys; print(sys.byteorder)'
```
