From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware - rt8129 - error -ENODEV: unknown chip XID 688, contact r8169 maintainers (see MAINTAINERS file)
Date: Wed, 18 Dec 2024 08:56:47 +0000
Message-ID: <350679.c2550732828@nixpkgs.nixlore.dev>
In-Reply-To: <350679@nixpkgs.nixlore.dev>
References: <350679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350679#issuecomment-2550732828
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For an update on this, [the fix](https://github.com/torvalds/linux/commit/f75d1fbe7809bc5ed134204b920fd9e2fc5db1df) is in the latest RC for 6.13. Nixos-24.11 has 6.6, so the fix will probably be in nixos-25.05.
> 
> In case somebody else finds this, a workaround is to use a 10€ USB ethernet dongle (I only realized this an hour into attempting to backport the patch to 6.6).

You can apply a workaround using the unstable kernel, I don't have the equipment right now, but when I got it, I will test it.
