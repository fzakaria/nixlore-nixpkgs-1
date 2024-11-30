From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS installer (still) cannot detect connection to internet
Date: Sat, 30 Nov 2024 23:46:12 +0000
Message-ID: <360593.c2509479687@nixpkgs.nixlore.dev>
In-Reply-To: <360593@nixpkgs.nixlore.dev>
References: <360593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360593#issuecomment-2509479687
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please correct me if I'm wrong, but it seems the installer *correctly* detected that you were not connected to the internet (you had not selected an SSID or anything). The issue here is that it was unclear how to proceed. Perhaps the title should be "NixOS GUI installer has no instructions on how to connect to wifi"

What you needed to do is click the wifi icon in the bottom right. The `wpa_supplicant` instructions only apply to the CLI install process, the GUI installer uses networkmanager and expects you to configure through the desktop interface.
