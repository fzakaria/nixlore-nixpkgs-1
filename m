From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_23: 1.23rc2 -> 1.23.0
Date: Wed, 14 Aug 2024 00:25:32 +0000
Message-ID: <334447.c2287489866@nixpkgs.nixlore.dev>
In-Reply-To: <334447@nixpkgs.nixlore.dev>
References: <334447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334447#issuecomment-2287489866
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if I should bump the default version of go here, or if we wait until .1 is released.

Please rebase this PR on master so we can merge 1.23.0 and open a separate PR for bumping the default.

Personally I'd wait for the .1 before changing the default but really depends on how much breakage there is and if people are willing to deal with fixing it.
