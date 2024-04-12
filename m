From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.5.1 -> 0.6.1, build from source
Date: Fri, 12 Apr 2024 21:09:57 +0000
Message-ID: <303638.c2052536577@nixpkgs.nixlore.dev>
In-Reply-To: <303638@nixpkgs.nixlore.dev>
References: <303638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303638#issuecomment-2052536577
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lunik1 First of all, thank you for having provided your [NUR feishin package](https://github.com/lunik1/nur-packages/tree/master/pkgs/feishin-appimage) (which I noticed just now is marked as `x86_64-linux` only :stuck_out_tongue:) to the community; I never got to use it because I focused on getting this to work out of stubbornness, but it was nice there was/is an alternative. (It's actually how I found out about NUR in the first place!)

Thank you so much for having tested this package on `darwin`; as I mentioned on the PR description, I couldn't test it on `darwin`, so I apologize for having broken it. I'll probably need to get a VM with MacOS working for testing this.

A quick `NixOS/nixpkgs` search based on "corrupted Electron dist" (from your logs) lead me to [this issue/comment](https://github.com/NixOS/nixpkgs/pull/224319#issuecomment-1493303894), which seems to point in the right direction.
