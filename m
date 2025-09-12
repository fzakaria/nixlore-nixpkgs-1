From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Fri, 12 Sep 2025 00:03:16 +0000
Message-ID: <415884.c3283023807@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3283023807
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am getting this error when clicking the run button on installed applications from bazaar both in the flatpak and the nixpkgs port, exit status 256 is just exit status 1 in C which is possibly that it can't find a binary it needs to execute? (just wondering here)
> 
> Weirdly enough I'm not getting any of that. Flatseal, OBS, and Boxbuddy all work for me. AFAIK I'm not doing anything non-standard to my library loading on my system. I used to have nix-ld installed, but that doesn't help as a nixpkgs contributor.

Okay I'm also not getting this anymore after I restarted my session. I'll see if I can reproduce it myself but it doesn't seem reproducible.
