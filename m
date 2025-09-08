From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking.wireless: wpa_supplicant.service crash when empty device list are passed
Date: Mon, 08 Sep 2025 11:20:48 +0000
Message-ID: <415837.c3265833032@nixpkgs.nixlore.dev>
In-Reply-To: <415837@nixpkgs.nixlore.dev>
References: <415837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415837#issuecomment-3265833032
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm ok with such a change (it would simplify the module significantly and make my life easier), but it is a breaking change.

I think that if someone wants to manually run the daemon it should be possible with just adding `wpa_supplicant` to `systemPackages`, so it may be ok. I have to test this, though.
