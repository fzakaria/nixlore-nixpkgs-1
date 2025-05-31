From: "iotku" <iotku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Sat, 31 May 2025 19:18:38 +0000
Message-ID: <404663.c2925616200@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-2925616200
X-GitHub-Login: iotku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a question related to this: what should I do with my existing ventoy installation on my pendrive? Should I hope it's not that bad and keep it? 

There's not *proven* major issues with Ventoy proper, but there's enough concern and ambiguity that I'm not sure I'd be comfortable with it in a high security environment which would actually be a likely target of a nation-state actor. (e.g. large corporation, government)

There's a response from the main author there finally https://github.com/ventoy/Ventoy/issues/3224

>Should I just do a vanilla grub install and write my own configuration? Any software which is similar which I could replace ventoy with?

Nothing really out of the box like Ventoy which is probably the best excuse they have for all the blobs, the average user just wants something that works without hassle and Ventoy is generally that.

There's nothing really keeping anyone from just imaging straight to flash drives other than the convenience factor which would give less points of failure, but that can be wasteful on large drives through traditional means which just take over the entire device.
