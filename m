From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: disable on powerpc64le
Date: Sun, 21 Jan 2024 16:01:19 +0000
Message-ID: <282591.c1902679660@nixpkgs.nixlore.dev>
In-Reply-To: <282591@nixpkgs.nixlore.dev>
References: <282591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282591#issuecomment-1902679660
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I need a clarification here: Is the problem with ShellCheck that you don’t like the checks or that the tests always fail because they depend on an effectively broken ghc?

ShellCheck is often conditionally enabled based on GHC availability. If GHC is technically available but effectively broken, it becomes a nuisance.
