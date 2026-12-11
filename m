From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orjson: turn into wrapper around meteorjson
Date: Fri, 11 Dec 2026 00:15:49 +0000
Message-ID: <600461.c7605074221@nixpkgs.nixlore.dev>
In-Reply-To: <600461@nixpkgs.nixlore.dev>
References: <600461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600461#issuecomment-7605074221
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211001549.Elq-YCEqUkM0A4kY6Z5DC6a7xkJSH4XoxyfbSUVf8zM@z>

Because this is a temporary fork (only maintained for 6 months), why not just override the orjson `src`? Otherwise we're introducing a package into nixpkgs which won't survive into 27.05.
