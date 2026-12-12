From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orjson: turn into wrapper around meteorjson
Date: Sat, 12 Dec 2026 18:16:15 +0000
Message-ID: <600461.c7657242653@nixpkgs.nixlore.dev>
In-Reply-To: <600461@nixpkgs.nixlore.dev>
References: <600461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600461#issuecomment-7657242653
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we backport this, we may need to mark it in some way. meteorjson is only maintained through May while 26.11 security updates are promised through June.
