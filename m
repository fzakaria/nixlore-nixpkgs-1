From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Tue, 21 Jan 2025 09:39:20 +0000
Message-ID: <372170.c2604175388@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2604175388
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My experience reusing NixOS modules as «modular» services on non-NixOS is that sometimes the config generation is put into a `let` so usage outside putting the config file in the command line of the start command is blocked. And sometimes there are files put into `/etc` which can be fished out from `/etc` generation code but not from a clear place in the module. That's why I think that maybe establishing some kind of best practices on where does the extra options go and where does the config file generation go might help with flexibility / reusability (and thus portability).
