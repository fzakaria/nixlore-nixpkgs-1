From: "Petrusion" <Petrusion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.05] Alt+Arrow suddenly changes TTY
Date: Mon, 04 Aug 2025 17:56:27 +0000
Message-ID: <422331.c3151825543@nixpkgs.nixlore.dev>
In-Reply-To: <422331@nixpkgs.nixlore.dev>
References: <422331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422331#issuecomment-3151825543
X-GitHub-Login: Petrusion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same problem within gnome DE.

If I do left_alt+arrow at any time **inside the gnome wayland graphical session** it will switch to another tty, effectively logging me out and throwing me back into GDM.

It is really workflow-breaking for me too because ctrl+left_alt+arrow switches workspaces in gnome.
