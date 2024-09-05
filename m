From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-sh: init at 2.4.0
Date: Thu, 05 Sep 2024 11:35:57 +0000
Message-ID: <339289.c2331293585@nixpkgs.nixlore.dev>
In-Reply-To: <339289@nixpkgs.nixlore.dev>
References: <339289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339289#issuecomment-2331293585
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jaekong Happy to help!

Also, `swift` on `master` is broken (can be seen here: https://hydra.nixos.org/build/270925308), I wasn't able to test `swift-sh` because of that

Result of `nixpkgs-review pr 339289` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- swift-sh
