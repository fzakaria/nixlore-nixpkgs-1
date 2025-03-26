From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Wed, 26 Mar 2025 01:00:02 +0000
Message-ID: <359680.c2752916287@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2752916287
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey!


Honestly I’m quite confused right now. What problem exactly is going on?

The original problem for this issue (alvr crashing if you used the mandatory vrmonitor launch args) has been miraculously fixed somehow sometime between December and March. 

ALVR 20.12.1 is working fine for me on latest nixos-unstable (with software encoding).

I’m the new ALVR maintainer on nixpkgs now and I will probably take a look into the nvenc/hardware encoding on nvidia thing soon (note that this doesn’t break alvr entirely, you just need to use software encoding), but that doesn’t seem to be what you’re talking about since the problem originally reported on this issue wasn’t related to nvidia. 


> ALVR supposedly also switched recently from flatpak to statically compiled, so this could explain the nix breakage.

Uhhh we’re compiling ALVR from source so I don’t see why that’d make a difference. Could you elaborate on what’s breaking for you, please? This seems like a new issue.
