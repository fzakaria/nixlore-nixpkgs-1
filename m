From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub2.12 Hash mismatch in fixed output derivation '/nix/store/bymdgh24nqpbi25rqnl30krcmj2kkxfb-23_CVE-2024-49504.patch.drv
Date: Sun, 29 Jun 2025 02:08:25 +0000
Message-ID: <413965.c3016222410@nixpkgs.nixlore.dev>
In-Reply-To: <413965@nixpkgs.nixlore.dev>
References: <413965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413965#issuecomment-3016222410
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @terxw, I resolved my problem somehow.

I have noticed some recent instability with git.savannah.gnu.org though

The patch you sent and the one from cgit have completely different headings, interesting.
