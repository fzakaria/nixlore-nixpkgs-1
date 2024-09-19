From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbStorage: apply upstream
Date: Thu, 19 Sep 2024 13:53:28 +0000
Message-ID: <284334.c2361053854@nixpkgs.nixlore.dev>
In-Reply-To: <284334@nixpkgs.nixlore.dev>
References: <284334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284334#issuecomment-2361053854
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because `scsi` over `usb` is hacky and problems like this occur. For example `discard_granularity` is almost always incorrectly populated. I don't want to touch `suspend` as you can get away with not using `suspend` at all, but you need to use `poweroff`.

I am changing the naming. We can disable this by default, if you prefer.
