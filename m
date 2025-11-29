From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_aitrack_0.6.5_=E2=86=92_0.7.1?=
Date: Sat, 29 Nov 2025 11:10:39 +0000
Message-ID: <415082.c3591580631@nixpkgs.nixlore.dev>
In-Reply-To: <415082@nixpkgs.nixlore.dev>
References: <415082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415082#issuecomment-3591580631
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Opentrack has a neuralnet tracker now. but I haven't used it yet.
> 
> Meanwhile I tried that and it works great! (IIRC the challenge then was getting OpenTrack's output into the various games that in theory might support head tracking.)

I mostly have the same problem now :)
Last year when I first tried Opentrack, I ran it on wine (lutris wine-ge) and worked really well. but I can't get it to run on ge-proton. 
I also tried the linux Opentrack using its wine output but it doesn't work for me when I set it to run ge-proton.

Edit.
I can't believe it took me this long to notice this. Proton sandboxes by default and opens a new wineserver for each application you run in a prefix. Running windows opentrack with `PROTON_REMOTE_DEBUG_CMD` works for me.
here's a more in depth guide about it:
https://www.reddit.com/r/linux_gaming/comments/110bkdn/running_trainers_within_the_same_proton_prefix_as/j8883zb/
