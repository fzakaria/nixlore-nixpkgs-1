From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xournalpp - pdf annotation tool can't export pdf (cairo error)
Date: Tue, 25 Feb 2025 14:05:25 +0000
Message-ID: <365575.c2682088105@nixpkgs.nixlore.dev>
In-Reply-To: <365575@nixpkgs.nixlore.dev>
References: <365575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365575#issuecomment-2682088105
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a duplicate of https://github.com/NixOS/nixpkgs/issues/358284, which was fixed months ago by https://github.com/NixOS/nixpkgs/pull/359029 in unstable. It just looks like nobody has bothered to backport the fix.

I've opened https://github.com/NixOS/nixpkgs/pull/385025.
