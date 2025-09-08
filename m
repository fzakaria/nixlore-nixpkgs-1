From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking.wireless: wpa_supplicant.service crash when empty device list are passed
Date: Mon, 08 Sep 2025 08:46:03 +0000
Message-ID: <415837.c3265237106@nixpkgs.nixlore.dev>
In-Reply-To: <415837@nixpkgs.nixlore.dev>
References: <415837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415837#issuecomment-3265237106
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not "crashing": wpa_supplicant is exiting with an error, and the log clearly says why. 

I could add an assertion, so that you can't build such an empty configuration, but some people like to simply enable the daemon and write /etc/wpa_supplicant.conf manually.
