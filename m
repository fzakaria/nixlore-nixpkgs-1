From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Tue, 22 Oct 2024 08:30:20 +0000
Message-ID: <348193.c2428612352@nixpkgs.nixlore.dev>
In-Reply-To: <348193@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#issuecomment-2428612352
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sodiboo @getchoo, I think we're good to merge now, right? I've been using this on my laptop for a couple of days now and everything seems to be working fine.

@getchoo I see that you decided to remove the polkit agent. I don't have a strong opinion either way, but I kind of liked the "batteries-included" idea with having the agent included by default and offering an option to disable it. I'm not familiar with how modules for other compositors deal with this though. The DEs definitely have this stuff included by default.

I don't think this is a blocker in any case, and I'm sorry about all the back-and-forth that this option has already caused, but I wouldn't mind personally if you'd re-add that part.
