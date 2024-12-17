From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: none of the panels that dock appear when I try to toggle it (like Timeline, Mixer, etc)
Date: Tue, 17 Dec 2024 10:56:44 +0000
Message-ID: <343456.c2548143252@nixpkgs.nixlore.dev>
In-Reply-To: <343456@nixpkgs.nixlore.dev>
References: <343456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343456#issuecomment-2548143252
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I might have misunderstood things. I thought that issue _was_ for fixing this?

I tested 4.4.4 from `nixpkgs-unstable` now, and I still get the same empty panels:

![image](https://github.com/user-attachments/assets/45ce8c04-f181-4384-9aa8-210ac4e89ee2)

Or did I misread what this issue is referring to when they say the panels don't open? They technically open for me, but they are all blank.

EDIT: Actually, after pressing "View > Restore the default layout", the panels closed and I can't open them at all. So I guess I _am_ experiencing the same thing. If I run the AppImage version and open a panel, then close the program and start the `nixpkgs` version, they again appear blank. In this state I can open more panels (albeit blank ones), but closing the last remaining one means I can't open them again.
