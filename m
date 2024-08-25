From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild's use of ssh -t corrupts terminal output when run in parallel
Date: Sun, 25 Aug 2024 12:19:56 +0000
Message-ID: <336967.c2308809804@nixpkgs.nixlore.dev>
In-Reply-To: <336967@nixpkgs.nixlore.dev>
References: <336967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336967#issuecomment-2308809804
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NixOS/nixpkgs/commit/09fd207cb8a6a1e654cdc9dc49610ebd456fe05d, we may need the tty for other things than `sudo`, so we do not have sufficient info for disabling the tty flag automatically.

Sounds ok to me. Make sure to document it in the man page.
