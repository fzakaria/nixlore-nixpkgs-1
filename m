From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib/tests: `misc.nix` is broken
Date: Tue, 17 Sep 2024 10:17:19 +0000
Message-ID: <342501.c2355200994@nixpkgs.nixlore.dev>
In-Reply-To: <342501@nixpkgs.nixlore.dev>
References: <342501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342501#issuecomment-2355200994
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, looking at `lib.debug.runTests`' source, the test names must begin with `test`  >_>'
