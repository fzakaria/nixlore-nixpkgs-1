From: "cospectrum" <cospectrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: configurable `LLVM_ENABLE_ASSERTIONS` flag
Date: Wed, 09 Oct 2024 20:46:33 +0000
Message-ID: <338065.c2403398728@nixpkgs.nixlore.dev>
In-Reply-To: <338065@nixpkgs.nixlore.dev>
References: <338065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338065#issuecomment-2403398728
X-GitHub-Login: cospectrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that https://github.com/NixOS/nixpkgs/pull/342040 introduced the way to add extra cmake flags to llvm in `unstable` branch. 
So now it should possible to pass `LLVM_ENABLE_ASSERTIONS` or any other cmake flag and it will be applied without problems. Am I right? @pwaller
