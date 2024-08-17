From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio system not working after an system upgrade on my thinkpad x1yoga gen5
Date: Sat, 17 Aug 2024 03:47:07 +0000
Message-ID: <330685.c2294610379@nixpkgs.nixlore.dev>
In-Reply-To: <330685@nixpkgs.nixlore.dev>
References: <330685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330685#issuecomment-2294610379
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, now that upstream is confirmed to be backporting the patches, I'd be happy to merge a Nixpkgs PR that applied them early, if somebody doesn't want to wait a week.

Thanks agains @alyssais for your support in this matter! For me, I can now wait for the next release.

> > I had the same problem and fixed it as [explained here](https://discourse.nixos.org/t/intel-tiger-lake-pro-audio-no-audio/40592?u=yajo) by adding:
> > [...]
> 
> Does this workaround need to be reverted or "doesn't it matter" once the fix is it?

I couldn't find anything but [this](https://docs.kernel.org/sound/hd-audio/models.html) about the term "dmic", which suggests that it's a "digital microphone".  So I guess this parameter dropps support for "digital microphones".  If you don't miss any functionality after adding this parameter, there shouldn't be a need to remove it later.
