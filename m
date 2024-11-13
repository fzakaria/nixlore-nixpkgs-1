From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: don't use vendored libs in tests
Date: Wed, 13 Nov 2024 14:22:32 +0000
Message-ID: <355345.c2473764837@nixpkgs.nixlore.dev>
In-Reply-To: <355345@nixpkgs.nixlore.dev>
References: <355345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355345#issuecomment-2473764837
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha. So the primary service the Travis CI CMake file is providing to us is to swallow all the errors?

Maybe we should just leave a comment that the data repository needs downloading for the tests and some of them fail, and remove the current code and disable them entirely for now until someone else gets them working. Or we could disable the failing 10%, I guess.
