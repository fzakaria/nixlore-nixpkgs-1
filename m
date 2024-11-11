From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: revert boot-breaking systemd-boot change
Date: Mon, 11 Nov 2024 22:25:15 +0000
Message-ID: <355290.r2428267231@nixpkgs.nixlore.dev>
In-Reply-To: <355290@nixpkgs.nixlore.dev>
References: <355290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355290#pullrequestreview-2428267231
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

SGTM since this is trading a QEMU VM boot bug for something that breaks boot on a bunch of real and popular hardware, and the patch appears to be fundamentally incorrect. But I’ll let @ElvishJerricco look at this too.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
