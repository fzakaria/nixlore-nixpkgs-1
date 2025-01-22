From: "fuma-afk" <fuma-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Wed, 22 Jan 2025 15:39:16 +0000
Message-ID: <359680.c2607581135@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2607581135
X-GitHub-Login: fuma-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > i also managed to make it work with Software encoding, but the quality and latency of doing so it's unbearable. Unfortunately, until nvidia hardware encoding works its not usable, the difference between using alvr on windows and on nix are like day and night for me atm.
> 
> Software encoding worked fine for me (before ALVR broke completely on NixOS, didn’t get to try the fix for this issue myself yet). Maybe try increasing the number of encoder threads used?

oh, i will definetly do so tyvm. What do you think a fair number of threads would be? i tried with 4 and it was a lagfest. My quest i running on a dedicated 5GZ wifi network which works flawlessly on windows so its really strange.

BTW just to add some contest: the OP had an error related to vulkan which i saw at some point and is what brought me to this PR.
I think i was having it without using the "open" option in my nvidia drivers and went away after i switched back to it ( i was doing several test with different drivers).

As for the inability to connect the oculus to the streamer i solved it by sideloading the version of alvr apk matching the one installed from nixpkgs rather than the latest apk.

To do that i manually downloaded the apk for 20.11.1 and used sidequest to upload it to the visor and all connection issues went away (although i still have very very bad framrate and latency).

Iìll give it a go with more threads when i have the chance!
