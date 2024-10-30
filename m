From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nitrokey-udev-rules
Date: Wed, 30 Oct 2024 05:36:34 +0000
Message-ID: <351921.c2445904235@nixpkgs.nixlore.dev>
In-Reply-To: <351921@nixpkgs.nixlore.dev>
References: <351921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351921#issuecomment-2445904235
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This approach makes sense to me.

A quick google search confirms that [Nitrokey/nitrokey-udev-rules](https://github.com/Nitrokey/nitrokey-udev-rules) is the currently endorsed way to get the udev rules, according to [official docs](https://docs.nitrokey.com/software/nitropy/linux/udev). (I didn't realise you were @robin-nitrokey, guess I didn't need to fact check that at all)

I'm happy to be co-maintainer of that `nitrokey-udev-rules` package and associated hardware module.
