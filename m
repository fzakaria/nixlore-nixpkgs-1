From: "ThePinkUnicorn6" <ThePinkUnicorn6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FIDO2 fails on firefox
Date: Thu, 29 Feb 2024 12:49:58 +0000
Message-ID: <292134.c1971072857@nixpkgs.nixlore.dev>
In-Reply-To: <292134@nixpkgs.nixlore.dev>
References: <292134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292134#issuecomment-1971072857
X-GitHub-Login: ThePinkUnicorn6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it is just creating the keys that is effected, because after creating the key in chromium logging in through firefox works.

> I just have `firefox` in my user packages. I'm unable to comfortably try a Live ISO right now due to Secure Boot.

Ok understandable. It is possible that it is an issue with my key, as I am using a rpi pico running the [pico keys firmware](https://www.picokeys.com/), but that would not make sense as to why it works with firefox on other distros but not NixOS.
