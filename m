From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usbutils is missing usbreset binary
Date: Thu, 08 Aug 2024 13:55:39 +0000
Message-ID: <329617.c2275897880@nixpkgs.nixlore.dev>
In-Reply-To: <329617@nixpkgs.nixlore.dev>
References: <329617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329617#issuecomment-2275897880
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `usbreset` doesn't have a man page, so `man` not working is expected.

in the master branch it has one, see [usbreset.1.in](https://github.com/gregkh/usbutils/blob/master/usbreset.1.in). But that’s still missing in the latest version tag, so that is not that important.

> You can test #329651 to see if the binary itself works as hoped.

Thanks for your fast reaction & PR. Took a long time for me to test it (or rather to find out how to test it), but it seems to work fine, thanks again.

(ran `nix shell github:eclairevoyant/nixpkgs/usbutils#usbutils`, then `sudo usbreset XXXX:XXXX` and said USB device disconnected & connected immediately as expected)
