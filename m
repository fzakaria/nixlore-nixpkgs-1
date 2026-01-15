From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing default terminal in KDE does not work with console app file associations in Dolphin
Date: Thu, 15 Jan 2026 12:40:50 +0000
Message-ID: <349721.c3754552478@nixpkgs.nixlore.dev>
In-Reply-To: <349721@nixpkgs.nixlore.dev>
References: <349721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349721#issuecomment-3754552478
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, accidentally nuked my .config, and ran into this issue again when I regenerated it. Setting the terminal correctly adds it to kdeglobals, but does not actually change the mime (I assume) so opening files with helix is broken again.

Running the command I used to fix it in the [op](https://github.com/NixOS/nixpkgs/issues/349721#issue-2598864070) results in this error:

`/run/current-system/sw/bin/xdg-mime: line 863: qtpaths: command not found`

I assume it fails to switch terminals because this command is broken. Currently can't find a way to switch it, so I have to run Kitty in the terminal manually and my file manager is useless because I can't launch a terminal at all.
