From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrcode: 0-unstable-2024-06-05 -> 0-unstable-2024-07-18
Date: Tue, 23 Jul 2024 23:23:08 +0000
Message-ID: <329417.c2246475081@nixpkgs.nixlore.dev>
In-Reply-To: <329417@nixpkgs.nixlore.dev>
References: <329417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329417#issuecomment-2246475081
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess the question is whether «terminal» means terminal emulator with light or dark background? I mostly encounter default-light-background ones, and there the QR code is in the black-on-white…
> 
> (In any case I think we currently have a version with the same behaviour before and after the update)

I added the feature so it seems that it's my fault. Maybe that could be a flag that allow the user to invert the colors. At first I am assuming that everyone is using dark terminals because out of the box AFAIK it's true with everything but xterm.

And who uses xterm by option lol
