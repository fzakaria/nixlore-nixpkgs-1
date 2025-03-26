From: "fuma-afk" <fuma-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Wed, 26 Mar 2025 10:17:18 +0000
Message-ID: <359680.c2753888627@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2753888627
X-GitHub-Login: fuma-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @LuNeder Thank you for the reply.

I can only speak for myself but:
Yes ALVR works on nix atm. I can launch it and stream, with CPU encoding only as you said.
I don't know if this is my issue only but for me with CPU encoding it's still unusable. It function in the strict meaning of the term as in: "it starts".
I tried both heavy stuff like HL:alyx but also things less taxing like a simple google earth VR and the framerate is really really bad. It acts as 240p old youtube video that is constantly buffering and i can see squares everywhere. I tried upping the CPU cores to 6 but performance is still horrible.
I don't have the most recent hardware by all means, but not the worst either. Here is what i got:
Oculus Quest 2
RTX 3070 8GB
AMD 5600X CPU
32GB RAM.
Dedicated 5GHZ wifi network.
Now if i dual boot into my windows partition, and use the same hardware i crank up everything to max and it works flawless, with no buffering nor frame drops. and the only difference between the two setups (apart from the os of course) is that in windows i can use hardware encoding.
So it's either something related to it or some shenanigans involving the nvidia gpu performing real bad on linux as usual. i have had this happen in a few games like cyberpunk for example which performed way better on windows due to native DLSS, but with the drivers becoming slowly better this seems to have vanished from most games which play just fine.

Anyway i'm just sharing my experience, ty for your work!
