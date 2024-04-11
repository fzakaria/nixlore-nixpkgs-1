From: "Noratrieb" <Noratrieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord fails to start
Date: Thu, 11 Apr 2024 18:46:42 +0000
Message-ID: <303157.c2050306842@nixpkgs.nixlore.dev>
In-Reply-To: <303157@nixpkgs.nixlore.dev>
References: <303157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303157#issuecomment-2050306842
X-GitHub-Login: Noratrieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That has the same issue of working the first time and crashing the second time... looks it's not the discord update then. Canary has the same issue. Very weird. Spotify and Obsidian (other electron apps) work perfectly fine..
Looks like I need to bisect this whole thing in that case.
