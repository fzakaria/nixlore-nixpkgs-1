From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: limit installer iso binary bootstraps
Date: Tue, 03 Jun 2025 10:05:38 +0000
Message-ID: <413539.c2934481936@nixpkgs.nixlore.dev>
In-Reply-To: <413539@nixpkgs.nixlore.dev>
References: <413539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413539#issuecomment-2934481936
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird question: why is sof-firmware on the list, but not linux-firmware?

excellent question ;)

Because `sof-firmware` is marked `sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ]` and `linux-firmware` isn't. Seems like an oversight in `linux-firmware` to me, but I wasn't confident in that, so I left that for a future PR :)
