From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoin: Add signature verification
Date: Thu, 12 Jun 2025 14:50:37 +0000
Message-ID: <415905.c2967158242@nixpkgs.nixlore.dev>
In-Reply-To: <415905@nixpkgs.nixlore.dev>
References: <415905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415905#issuecomment-2967158242
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah.  I don't know if there is a `preUnpackPhase` hook, but somewhere around there.  Maybe you need to add a custom Phase; I'm not sure.

I haven't done this in the past because it seems hard to do well.  Once the "official" Bitcoin Core signing key was retired, it became even harder to do well, so I gave up on the idea myself.

Perhaps you can come up with something suitable.
