From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad Error/Crash when saving Symbol or Footprint Libraries
Date: Wed, 09 Oct 2024 11:38:46 +0000
Message-ID: <347150.c2402079356@nixpkgs.nixlore.dev>
In-Reply-To: <347150@nixpkgs.nixlore.dev>
References: <347150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347150#issuecomment-2402079356
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, i've been ignoring a fair bunch of pings about KiCad lately
including the one about the 8.0.5 update
in part because others seem to respond faster than i could
(and because i'm not feeling motivated to work on it lately)

i should note that while i've most likely used KiCad in a way that would have cause this bug, that was probably even before version 7
and my test routine (which i didn't perform on the most recent update(s?)) does not cover checking for this
(though that routine does show a 2:1 cursor translation vs cursor movement here)
(and i've been having graphics issues with KiCad long enough that i've mostly been waiting for stuff to catch up to wayland before actually putting effort into the package again)

KiCad not always playing well with a read-only path is a known issue
(https://gitlab.com/kicad/code/kicad/-/issues/12941)

but i strongly recommend opening an issue with them about this
(i don't think it's their intent to modify the library when not even adjusting the active/visible settings...)
