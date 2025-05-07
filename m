From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Wed, 07 May 2025 19:20:39 +0000
Message-ID: <404663.c2859969639@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-2859969639
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `meta.license = lib.licenses.unfree` to at band-aid inherited licensing issues
> 
> every day we inch closer to `lib.licenses.illegal`.
> 
> I think removal is probably the way to go here. I know a lot of people like Ventoy, but they really shouldn't be using it.

We could probably hack together a ventoy replacement by generating an ISO that uses [GRUB](https://github.com/thias/glim) (since you can add entries and you can program them. Libreboot uses GRUB on the firmware with a custom config so you can also do true FDE).
