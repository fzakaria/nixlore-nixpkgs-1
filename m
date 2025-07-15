From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 25.05: raspberry pi zero 2W firmware won't connect to some access points
Date: Tue, 15 Jul 2025 20:05:57 +0000
Message-ID: <425395.c3075350055@nixpkgs.nixlore.dev>
In-Reply-To: <425395@nixpkgs.nixlore.dev>
References: <425395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425395#issuecomment-3075350055
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If my arithmetic is right, according to https://github.com/torvalds/linux/blob/master/drivers/net/wireless/broadcom/brcm80211/brcmfmac/feature.h 0x2000 is bit 13, which is `BRCMF_FEAT_FWSUP` - "FWSUP: Firmware supplicant." Not sure what that does exactly, or what the implications of disabling for all RPis might be. ~Some other googling suggests that recent changes in wpa_supplicant may also be implicated here.~
