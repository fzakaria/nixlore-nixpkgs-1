From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider using python3Full for home-assistant
Date: Thu, 12 Sep 2024 00:39:14 +0000
Message-ID: <341001.c2345031985@nixpkgs.nixlore.dev>
In-Reply-To: <341001@nixpkgs.nixlore.dev>
References: <341001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341001#issuecomment-2345031985
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Certain custom Home Assistant components, such as [ble_monitor](https://github.com/custom-components/ble_monitor/) which I'm attempting to package require Python built with Bluetooth support

Is that because https://github.com/ukBaz/python-btsocket requires it?
We have that [packaged](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/btsocket/default.nix) and so far nobody complained about it not being supported.
