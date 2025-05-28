From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] `mkDerivation`: support `__functor` functions and clean up
Date: Wed, 28 May 2025 16:42:32 +0000
Message-ID: <411760.c2916978003@nixpkgs.nixlore.dev>
In-Reply-To: <411760@nixpkgs.nixlore.dev>
References: <411760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411760#issuecomment-2916978003
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> swath of eval failures

They're not failures, but warnings that we don't allow, and that happened because the second commit made the warning apply to all `mkDerivation`s instead of a somewhat arbitrary subset.
This was somewhat expected, and can be handled by just fixing those warnings, similar to how the introduction of the warning was presumably handled in the first place.
