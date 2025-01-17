From: "Judafa" <Judafa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/Nvidia: Cant use GPU in a X session
Date: Fri, 17 Jan 2025 16:11:41 +0000
Message-ID: <374387.c2598697717@nixpkgs.nixlore.dev>
In-Reply-To: <374387@nixpkgs.nixlore.dev>
References: <374387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374387#issuecomment-2598697717
X-GitHub-Login: Judafa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, added those four lines of your last comment and just wanted to say ... that completely solved my issues!
X sessions work fine now, no more crashes (after ~2 hours of usage), no more visual glitches. That also solved some other minor issue (long waiting time until the login screen appear, including the tty showing up for a few seconds)

I guess the code you just gave activated the intel gpu (the output of "sudo lshw -c display" now mentions the intel gpu as normal).
The offload functionnality of the nvidia gpu seems to work great: I could play a video game flawlessly.

Many, many thanks, I was about to switch to back to arch linux. The only thing that works noticeably better there (kde plasma, EndeavourOS, tried it today for  couple of hours) is that there is no screen tearing. I learned to live with it, but it's always nice to avoid those big horizontal stripes that sometimes renders os ugly.

Marking the issue as solved
