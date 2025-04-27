From: "Chan-Siu-Man" <Chan-Siu-Man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nickel: 1.10.0 -> 1.11.0
Date: Sun, 27 Apr 2025 22:07:24 +0000
Message-ID: <401623.c2833661971@nixpkgs.nixlore.dev>
In-Reply-To: <401623@nixpkgs.nixlore.dev>
References: <401623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401623#issuecomment-2833661971
X-GitHub-Login: Chan-Siu-Man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the confusion of the earlier commit, which in fact failed tests due to missing `git`.

I have fixed the tests by adding `gitMinimal` to `nativeBuildInputs`.
