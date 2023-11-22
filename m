From: "JerrySM64" <JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `linux-zen` VP9 VAAPI decoding stutters heavily on RX 6000 series GPUs
Date: Wed, 22 Nov 2023 19:12:16 +0000
Message-ID: <269016.c1823347589@nixpkgs.nixlore.dev>
In-Reply-To: <269016@nixpkgs.nixlore.dev>
References: <269016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269016#issuecomment-1823347589
X-GitHub-Login: JerrySM64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the 6950 XT can do it for sure. I mean, my 6650 XT can also do it. I was asking because I'm not sure about the 6500 and 6400.
That's something, I currently cannot test. My 144 Hz monitor is at home where the internet isn't working, but I doubt that it's related tbh. Don't quote me on that one though.
I just made the PR with the 6.6.2 kernels. If that doesn't fix it, I'll have to return to this issue when my internet is working again, I'm afraid.
