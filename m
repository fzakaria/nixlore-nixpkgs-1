From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.11] readline: 8.2p1 -> 8.2p7
Date: Wed, 10 Jan 2024 19:12:44 +0000
Message-ID: <280090.c1885488235@nixpkgs.nixlore.dev>
In-Reply-To: <280090@nixpkgs.nixlore.dev>
References: <280090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280090#issuecomment-1885488235
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: This is needed for Readline to build with MinGW, which in turn is needed for Nix to build with MinGW with REPL support.
