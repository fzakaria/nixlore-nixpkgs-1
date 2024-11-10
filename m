From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miriway: 24.09 -> 24.10.1
Date: Sun, 10 Nov 2024 13:59:39 +0000
Message-ID: <353939.c2466747497@nixpkgs.nixlore.dev>
In-Reply-To: <353939@nixpkgs.nixlore.dev>
References: <353939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353939#issuecomment-2466747497
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Due to https://github.com/Mic92/nixpkgs-review/issues/77 the review won't run `miriway.passthru.tests` for you, which would run afew basic tests of the compositor inside a VM. Feel free to do that if you want, otherwise I'll just wait for OfBorg to eventually eval & run them and merge if that all goes well.
