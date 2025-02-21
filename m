From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: make it easier to override Persistent setting of timers
Date: Fri, 21 Feb 2025 16:28:56 +0000
Message-ID: <373318.c2675008336@nixpkgs.nixlore.dev>
In-Reply-To: <373318@nixpkgs.nixlore.dev>
References: <373318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373318#issuecomment-2675008336
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with adding `mkDefault` (on all three modules in the file) instead. Want me to create a new PR for that?

There are a couple dozen more hardcoded `Persistent = (true|"true"|"yes")` instances in nixpkgs, so alternatively I could just close this PR and deal with the inconsistency until a bigger plan exists.
