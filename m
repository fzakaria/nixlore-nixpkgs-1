From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Sun, 07 Jan 2024 01:44:46 +0000
Message-ID: <273807.c1879909493@nixpkgs.nixlore.dev>
In-Reply-To: <273807@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#issuecomment-1879909493
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails to compile on aarch64-darwin: [gist.github.com/2xsaiko/67226874354a43eb5d2311a1b9c18375](https://gist.github.com/2xsaiko/67226874354a43eb5d2311a1b9c18375)

I've collaborated with @felixalbrigtsen to fix this particular test, but there are some new failures for `check-bx509` and `check-httpkadmind` now

Edit: seems to be working now. Could you try rebuilding @2xsaiko?
