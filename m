From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.matplotlib: 3.9.0 -> 3.9.1
Date: Mon, 12 Aug 2024 07:28:18 +0000
Message-ID: <332432.c2283276596@nixpkgs.nixlore.dev>
In-Reply-To: <332432@nixpkgs.nixlore.dev>
References: <332432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332432#issuecomment-2283276596
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now aarch64-linux looks like a failure withing matplotlib tests? Not sure how fragile this test should be normally

Oh I think this test failed also with 3.9.0 , and yes these tests are a bit fragile, but it's OK, this `passthru.tests.withOutdatedFreetype` derivation is not meant to be used by anyone, but rather only show us how much we are good. I'll leave it as is, since the fact that the other other tests pass and the fact even `sage` is green on x86_64-linux is good enough at this point.
