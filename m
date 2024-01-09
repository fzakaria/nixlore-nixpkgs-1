From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] denaro: 2023.11.0 -> 2024.1.0
Date: Tue, 09 Jan 2024 10:32:30 +0000
Message-ID: <279191.c1882813727@nixpkgs.nixlore.dev>
In-Reply-To: <279191@nixpkgs.nixlore.dev>
References: <279191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279191#issuecomment-1882813727
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It does run on my computer tho. @kashw2 could you provide more details?
> 
> Sure, when I'm attempting to start the application after building I'm given the error: `(process:42096): Gtk-WARNING **: 10:10:25.407: Failed to open display` I haven't tried it in Gnome or another X Server DE however this looks like a message I've seen from other applications when launched on Wayland.

This message is pretty common for any GTK application run from terminal I think.
