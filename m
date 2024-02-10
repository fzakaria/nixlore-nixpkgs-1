From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jishaku: init at 2.5.2
Date: Sat, 10 Feb 2024 22:15:18 +0000
Message-ID: <287864.c1937266549@nixpkgs.nixlore.dev>
In-Reply-To: <287864@nixpkgs.nixlore.dev>
References: <287864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287864#issuecomment-1937266549
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither package provides tests, unless it's something that *must* be done I think it'll be fine as both modules are using `fetchPypi` over `fetchFromGitHub`.
