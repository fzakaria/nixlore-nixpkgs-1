From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc9122: init at 9.12.2
Date: Sun, 30 Mar 2025 21:36:44 +0000
Message-ID: <390207.c2764756672@nixpkgs.nixlore.dev>
In-Reply-To: <390207@nixpkgs.nixlore.dev>
References: <390207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390207#issuecomment-2764756672
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't reproduce the failure. This time GHC 9.6 built fine and I got a random failure somewhere later. Could have been an overloaded community-builder I ran this on

Over the course of many ghc builds locally, I've ran into odd non reproducible failures a couple times. If I'm remembering right, it was always when there was more than just one ghc building, so it might have been the oom killer or some bug that only surfaces under heavy load
