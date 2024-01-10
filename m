From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Wed, 10 Jan 2024 22:09:24 +0000
Message-ID: <276050.c1885820853@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#issuecomment-1885820853
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried building `flutter` from `nixpkgs-unstable` on my x86_64-darwin VM(without the binary cache, `--option substitute false`). And I got a compile error for flutter tools version 3.13.8.

The binary cache somehow has a successful build of flutter_tools on unstable.
But when compiling it locally it doesn't work.. Or at least that's from my experience on a VM.

I guess that means this PR wasn't the one that introduced this problem.. Maybe an issue in the sandboxing for darwin? Or am I missing something?
