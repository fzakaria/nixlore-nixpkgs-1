From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sigrok-cli: x2lafw: Failed to open potential device LIBUSB_ERROR_ACCESS
Date: Wed, 18 Sep 2024 20:26:15 +0000
Message-ID: <342825.c2359342588@nixpkgs.nixlore.dev>
In-Reply-To: <342825@nixpkgs.nixlore.dev>
References: <342825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342825#issuecomment-2359342588
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that udev rules from libsigrok were not installed but required. #342878 aims to address this
