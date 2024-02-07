From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: fix build for aarch64-darwin
Date: Wed, 07 Feb 2024 11:47:18 +0000
Message-ID: <279185.c1931874693@nixpkgs.nixlore.dev>
In-Reply-To: <279185@nixpkgs.nixlore.dev>
References: <279185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279185#issuecomment-1931874693
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course. It also looks like x86-64 darwin is failing, I'm investigating whether I can debug this cross compiling from aarch64.

Just wondering @n8henrie, was the problem on x86 darwin resolved before this got merged? On my aarch64 mac this works perfectly, but the same system configuration fails to build on my x86-64 mac (because of neovide).
