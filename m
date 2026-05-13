From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpupower-gui launches through CLI but fails to launch through .desktop file
Date: Wed, 13 May 2026 07:55:08 +0000
Message-ID: <303084.c4438658758@nixpkgs.nixlore.dev>
In-Reply-To: <303084@nixpkgs.nixlore.dev>
References: <303084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303084#issuecomment-4438658758
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of note, `gapplication launch org.rnd2.cpupower_gui` works fine on my system - NixOS 25.11, I'm not using Gnome/KDE.

Jan clarified what could be done and some pros/cons.
I'm not sure if meanwhile things changed. 2 years have passed.
If anyone opens a PR with a proposal for a fix, please link back to this issue.

I'm happy to handover if someone else wants to take this forward.
I'm not familiar enough with this tooling and what could still be the source of the issue or how to fix it. As indicated, it works for me...
