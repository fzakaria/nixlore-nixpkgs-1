From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] postgresql: refactor and cleanup
Date: Sun, 03 Mar 2024 14:43:15 +0000
Message-ID: <292993.c1975185305@nixpkgs.nixlore.dev>
In-Reply-To: <292993@nixpkgs.nixlore.dev>
References: <292993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292993#issuecomment-1975185305
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unclear to me why `postgresql, postgresql.passthru.tests on x86_64-darwin` [fails](https://logs.ofborg.org/?key=nixos/nixpkgs.292993&attempt_id=ac5fcd59-7aee-4e0f-8798-30fdd07aff14).

It says something about a readline-related failure. Is that related to this?

> There was a `readline` passthru attribute introduced around 20 years ago - but entirely unused. Removed.

I don't see how, though.
