From: "mlaradji" <mlaradji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add taskwarrior3 and taskchampion-sync-server
Date: Fri, 12 Apr 2024 19:45:27 +0000
Message-ID: <303632.c2052427250@nixpkgs.nixlore.dev>
In-Reply-To: <303632@nixpkgs.nixlore.dev>
References: <303632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303632#issuecomment-2052427250
X-GitHub-Login: mlaradji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice work! Both client and server work. Ship it!
> 
> PS: Just curious how to deal with clash of binary names. I have already have a utility called `task` (taskfile.dev). Do you have any suggestion how to rename it on my system so they don't interfere?

You could rename it to `tw`, which I think is a common alias people use. `taskw` would also work. Unfortunately, there are applications which depend on taskwarrior that expect to find the executable named as `task`.
