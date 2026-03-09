From: "rgoldberg" <rgoldberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor mas package + update from 1.9.0 release -> 2.1.0 release
Date: Mon, 09 Mar 2026 04:25:13 +0000
Message-ID: <400745.c4021012388@nixpkgs.nixlore.dev>
In-Reply-To: <400745@nixpkgs.nixlore.dev>
References: <400745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400745#issuecomment-4021012388
X-GitHub-Login: rgoldberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy Thanks.

In fall 2026, when Apple & Homebrew Core no longer support macOS 14, I am planning to require macOS 15+ to run mas.

Will that cause any issues for nix?

Only MacBook Airs from 2018 & 2019 can run macOS 14 but not 15; people who use mas should be less likely than others to use Airs, especially ones so old, so there seems to be little downside to requiring macOs 15+ for mas.

The upside, though, is much larger, as mas can finally use Swift Configuration, AsyncSequence<Element, Failure>, Atomic, builtin jq, etc.

See mas-cli/mas#1024
