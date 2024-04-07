From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.arrow: workaround to reduce future`arrow-cpp` mismatches and fix build for `darwin`
Date: Sun, 07 Apr 2024 10:46:11 +0000
Message-ID: <294933.c2041425700@nixpkgs.nixlore.dev>
In-Reply-To: <294933@nixpkgs.nixlore.dev>
References: <294933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294933#issuecomment-2041425700
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where does the R development take place if not that repository? The CRAN metadata points to https://github.com/apache/arrow.

yes but we don't have any guarantee that the R code is in a state that will build the R package when a major release of arrow cpp is released, I believe
