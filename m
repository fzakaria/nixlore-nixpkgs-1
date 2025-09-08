From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Mon, 08 Sep 2025 12:01:46 +0000
Message-ID: <415884.c3265968367@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3265968367
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am getting this error when clicking the run button on installed applications from bazaar both in the flatpak and the nixpkgs port, exit status 256 is just exit status 1 in C which is possibly that it can't find a binary it needs to execute? (just wondering here)

Weirdly enough I'm not getting any of that. Flatseal, OBS, and Boxbuddy all work for me. AFAIK I'm not doing anything non-standard to my library loading on my system. I used to have nix-ld installed, but that doesn't help as a nixpkgs contributor.
