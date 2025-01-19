From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcc: 2018-04-05 -> 0.0.7-unstable-2025-01-13
Date: Sun, 19 Jan 2025 17:46:09 +0000
Message-ID: <374840.c2600957968@nixpkgs.nixlore.dev>
In-Reply-To: <374840@nixpkgs.nixlore.dev>
References: <374840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374840#issuecomment-2600957968
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since WCC now has proper releases, should we not use those instead? Or are we on unstable due to failures with building with GCC 14? If we want to keep using the unstable `master`, the year should be 2025, not 2024. And according to the versioning guidelines, should we not use `0.0.7-unstable-2025-01-13` version, then?

Stayed on that revision because of the gcc 14 build fix. Doesn't seems that they regular releases anyway.
