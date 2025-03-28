From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: arandr
Date: Fri, 28 Mar 2025 09:19:12 +0000
Message-ID: <383869.c2760647519@nixpkgs.nixlore.dev>
In-Reply-To: <383869@nixpkgs.nixlore.dev>
References: <383869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383869#issuecomment-2760647519
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still only glanced at this issue, and when I saw this is part of a probably more complex issue that affects other packages ([#384708](https://github.com/NixOS/nixpkgs/issues/384708)), I didn't bother trying to solve it.

Ah, that's a good point: looks like there's two issues here: the `dist-info/RECORD` one and the manpage date one

@TessyJames28 I think fixing just one of those two issues would already be a nice win!
