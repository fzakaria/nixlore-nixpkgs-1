From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Mon, 11 Mar 2024 17:45:58 +0000
Message-ID: <294988.c1989064141@nixpkgs.nixlore.dev>
In-Reply-To: <294988@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#issuecomment-1989064141
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, why do we prefer `python3*Packages` over `python3*.pkgs` while we have to override it by overriding `python3*` and then access `python3*.pkgs`? After the adoption of this pattern, we'll need to do such kind of overriding often, and it's necessary to have a sensible way of overriding.
