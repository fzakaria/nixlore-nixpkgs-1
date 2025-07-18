From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Fri, 18 Jul 2025 21:58:20 +0000
Message-ID: <420888.c3090813854@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3090813854
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In any case, these objections aren't related to the implementation of m1n1 derivation in this PR, nor would this being merged cause adverse consequences to downstream Nix projects and nixos-apple-silicon.

I feel like we are having a much larger discussion about how to approach Asahi Linux porting as a whole which should be handled in other communication channels outside of the PR tracker (and preferably handled before the work gets done and submitted for review). 

***

And speaking frankly, I feel unable to contribute to downstream nixos-apple-silicon as none of my own PRs have been responded to and some others are just waiting already approved. There hasn't been any activity in it by the maintainers for 2+ weeks and counting (and there are 3 maintainers listed). 

In the end, if I want to develop on porting Asahi to NixOS, upstreaming the existing codebase feels like my only outlet, so I feel dejected when listed maintainers of nixos-apple-silicon come into this PR requesting changes and declaring we should wait and yet no movement happens downstream. 

I don't like confronting people on timelines in open source projects, but weeks of stalling and radio silence isn't productive. Especially when I submit PRs like https://github.com/nix-community/nixos-apple-silicon/pull/314 that don't touch functionality and only exist to make the project more open to contributors and there's no response for weeks (besides the +1s from other users).
