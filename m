From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trezor-suite fails to see device
Date: Sun, 11 Feb 2024 21:55:20 +0000
Message-ID: <281975.c1937884517@nixpkgs.nixlore.dev>
In-Reply-To: <281975@nixpkgs.nixlore.dev>
References: <281975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281975#issuecomment-1937884517
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this _extremely show-stopping bug_?
> 
> You said it works when you unlock the device before connecting to the Suite, didn't you?

No. I said that if I connect and unlock my device prior to opening the suite, the status page shows that a device is connected. The GUI app still sits at the "Connect a device" screen. It is non-functional and emits no logs indicating a failure to read a USB device or similar such issue.
