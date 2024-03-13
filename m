From: "rjpcasalino" <rjpcasalino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl8852au: init at 70bdde2
Date: Wed, 13 Mar 2024 03:22:40 +0000
Message-ID: <279702.c1993306349@nixpkgs.nixlore.dev>
In-Reply-To: <279702@nixpkgs.nixlore.dev>
References: <279702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279702#issuecomment-1993306349
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~this probably is a matter of compiling the driver (in)correctly but I get `SAE unsupported: rtl8852bu needs CMD_EXTERNAL_AUTH for SAE` when I attempt to connect to a hidden network with `iwctl` ; I am using `WPA3` but this might be a problem just with `iwd` https://lore.kernel.org/all/214422a4-25bc-4676-8a4a-8bf8d67c7ab9@gmail.com/T/~ I can confirm that rtl8852bu is working at least :)  - one does not need to use `useDHCP` for the interface - `iwd` will handle it
