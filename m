From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: aacgain: autoreconf: error: 'configure.ac' is required
Date: Thu, 14 Dec 2023 14:52:37 +0000
Message-ID: <273907.c1855995087@nixpkgs.nixlore.dev>
In-Reply-To: <273907@nixpkgs.nixlore.dev>
References: <273907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273907#issuecomment-1855995087
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there even any more reason for beets to depend on aacgain (nor mp3gain for that matter) since AFAIK the default replaygain backend was changed to ffmpeg?

@jansol

The default replaygain backend looks to still be mp3gain/aacgain (depending on which is available):

https://github.com/beetbox/beets/blob/60ad1ba0d2ba9bf117f5dacd798f184e77b881c7/beetsplug/replaygain.py#L1228

https://github.com/beetbox/beets/blob/60ad1ba0d2ba9bf117f5dacd798f184e77b881c7/beetsplug/replaygain.py#L603-L609
