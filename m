From: "ebardie" <ebardie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: aic8800_driver
Date: Tue, 05 Aug 2025 21:46:36 +0000
Message-ID: <342133.c3156747636@nixpkgs.nixlore.dev>
In-Reply-To: <342133@nixpkgs.nixlore.dev>
References: <342133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342133#issuecomment-3156747636
X-GitHub-Login: ebardie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha!  There are relevant looking patches in the `debian/patches` directory.  Something to try next time \o/

**update 2025-08-07**:

Compiling fine with the patches.  The modules even load \o/

My device needs `usb-modeswitch -K` plus the the vendor and product options to get out of MSC mode, but *then* the driver complains that it can't see the firmware, so next up is dealing with that.
