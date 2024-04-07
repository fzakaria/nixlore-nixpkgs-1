From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.arrow: workaround to reduce future`arrow-cpp` mismatches and fix build for `darwin`
Date: Sun, 07 Apr 2024 10:50:51 +0000
Message-ID: <294933.c2041427367@nixpkgs.nixlore.dev>
In-Reply-To: <294933@nixpkgs.nixlore.dev>
References: <294933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294933#issuecomment-2041427367
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Where does the R development take place if not that repository? The CRAN metadata points to https://github.com/apache/arrow.
> 
> yes but we don't have any guarantee that the R code is in a state that will build the R package when a major release of arrow cpp is released, I believe

it could happen, but it is rather unlikely. at release stage they seem to synchronize all downstream package like for R, python etc. https://github.com/apache/arrow/commit/a61f4af724cd06c3a9b4abd20491345997e532c0#diff-71852d5b939936af45e8e9b501688fd48fff455de44fed8130896dd5ea8b89d5 pretty sure they take care it compiles for releases.
