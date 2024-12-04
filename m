From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add option neededForBoot
Date: Wed, 04 Dec 2024 10:19:55 +0000
Message-ID: <360092.c2516859849@nixpkgs.nixlore.dev>
In-Reply-To: <360092@nixpkgs.nixlore.dev>
References: <360092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360092#issuecomment-2516859849
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe i can trigger the service when device goes active?

I thought that is what was supposed to happen automatically, I guess I was wrong.
I'll have to run some tests, but thankfully I do have a USB ethernet device. 

> or somehow add a udev rule when neededForBoot = true?

That could be an option, yes. I would first try to make it work without, if possible, though.
