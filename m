From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vgmtrans-beta: Add separate beta build of vgmtrans
Date: Sun, 09 Nov 2025 17:20:33 +0000
Message-ID: <413719.c3508544537@nixpkgs.nixlore.dev>
In-Reply-To: <413719@nixpkgs.nixlore.dev>
References: <413719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413719#issuecomment-3508544537
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's strange that I wasn't pinged until yesterday, but that's beside the point.

We usually don't package beta releases of software in Nixpkgs unless it's either necessary to use the software (e.g. stable version does not exist/does not build/etc.) or if it's truly important enough and will be used by many users. I don't see how either of these two cases are true here. Could you outline your motivation behind this a bit more first?
