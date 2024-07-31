From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Wed, 31 Jul 2024 06:49:53 +0000
Message-ID: <330685.c2259797184@nixpkgs.nixlore.dev>
In-Reply-To: <330685@nixpkgs.nixlore.dev>
References: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2259797184
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Based on the findings by @Yarny0 I found two patches which are in 6.10.y kernel-branch but not in the 6.6.43 release. By applying them to 6.6.43 in the current nixos-24.05 it seems work again.
> boot.kernelPatches

This fixed the issue for me, thanks!
