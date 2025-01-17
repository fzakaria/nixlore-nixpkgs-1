From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Easy Effects 7.1.9: enabling "delay effect" blocks output of audio
Date: Fri, 17 Jan 2025 00:54:20 +0000
Message-ID: <360684.c2597208368@nixpkgs.nixlore.dev>
In-Reply-To: <360684@nixpkgs.nixlore.dev>
References: <360684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360684#issuecomment-2597208368
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for bumping, this must've got lost in my inbox
> 
> The above PR should fix it :)

Well funny enough, there's actually a small bug with 7.2.3, where Easy Effects will cut all audio, despite being connected via pipewire. It's been happening for me on VLC when I change at least several tracks.

It's not as limiting as the "Delay" effect bug I mentioned in 7.1.9, so I guess 7.2.3 is still the better version between the two.
