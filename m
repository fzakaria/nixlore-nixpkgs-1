From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Fri, 21 Mar 2025 21:25:01 +0000
Message-ID: <388902.c2744476878@nixpkgs.nixlore.dev>
In-Reply-To: <388902@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#issuecomment-2744476878
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And having a module that removes it everywhere would not be worth the substantial effort IMO.

Yeah thinking about that again, it'd be a total mess lol

> And at that point, I would probably prefer the easier solution of disabling it in GDM.

Implemented this instead. Let me know if I handled the Xsession wrapping stuff right!
