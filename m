From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Fri, 24 Oct 2025 15:02:55 +0000
Message-ID: <271762.c3443630663@nixpkgs.nixlore.dev>
In-Reply-To: <271762@nixpkgs.nixlore.dev>
References: <271762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762#issuecomment-3443630663
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon I wrote some test cases locally (with the modularized Python `tests.overriding` test-cases cherry-picked from #267296), and they passed. Should I push it here or should we do it in a subsequent PR?
