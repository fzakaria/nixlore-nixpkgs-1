From: "HippieMitch" <HippieMitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM: Can't login into plasma wayland sessions / sddm-helper exited with 1
Date: Fri, 23 Feb 2024 20:15:03 +0000
Message-ID: <287646.c1961929676@nixpkgs.nixlore.dev>
In-Reply-To: <287646@nixpkgs.nixlore.dev>
References: <287646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287646#issuecomment-1961929676
X-GitHub-Login: HippieMitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just logging into a black screen in Plasma 5 and 6 RC2 on a Wayland session at random times.  X11 becomes buggy, but at least lets me use KRunner.  If I delete .config it works again for awhile, but this isn't ideal.  I see the same thing in logs.  It is something stored in my home .config directory, but I'm having trouble isolating it.  I'm tracking unstable on a 13th gen i5 Framework 13.  In my case I can change TTY's with sddm using X11, but not Wayland.
