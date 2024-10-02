From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/filesystems: fix special file-systems for systemd-nspawn
Date: Wed, 02 Oct 2024 21:46:53 +0000
Message-ID: <345899.c2389749700@nixpkgs.nixlore.dev>
In-Reply-To: <345899@nixpkgs.nixlore.dev>
References: <345899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345899#issuecomment-2389749700
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> isContainer is far reaching in implications, much further than it was ever intended

and even further than I was aware of I guess.

> Maybe this PR could instead introduce an option specifically for nspawn, and condition based on that?

Yeah, sounds good.
This will be the only place I'll special-case for nspawn for now.
