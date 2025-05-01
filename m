From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-color-emoji: TTF file is broken / incompatible with some apps
Date: Thu, 01 May 2025 18:25:25 +0000
Message-ID: <396793.c2845429074@nixpkgs.nixlore.dev>
In-Reply-To: <396793@nixpkgs.nixlore.dev>
References: <396793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396793#issuecomment-2845429074
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed the broken emojis too. Honestly I don't know how long they've been broken - different programs seem to be broken at different times. I feel like they've been broken and unbroken maybe half a dozen times. At this point I'm sort of numb and I email myself and check my phone if I want to see the emojis properly. 😔

unifont is a separate issue, @elfenermarcell please open a separate ticket if you have a clear issue. But my understanding is that unifont is BMP only and doesn't do most of CJK, you need unifont_upper and/or the Noto Sans CJK font. And also maybe hanazono for some of the really obscure glyphs, I don't remember if Noto Sans CJK has gotten to 100% coverage or not.

But yeah... about fixing the emojis... that size difference is very interesting. I know for a fact that some Google fonts (like for example the "new" black and white emoji set, https://github.com/googlefonts/noto-emoji/issues/390) are simply not open-source in the sense that you can build them - they're available under free licenses but the sources are not. It sounds like the Google Font version is at least a little more compatible, what do people think about just packaging that "binary" version instead?
