From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sat, 21 Jun 2025 15:29:11 +0000
Message-ID: <287923.c2993635515@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2993635515
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > With all that said, if you already though of a nice ux to open just one port of the two feel free to share.
> 
> 
> 
> I think that defining two options is the best approach here: `openWebUIPort` and `openTorrentingPort`.

Possible, it'd come with some reworking of the tests as well. 

I'll leave it to fsnkty, but I'd suggest to postpone this change for now, since opening the firewall is not a major functionality of this service. Delaying a merge for this reason would not be worth it imo, especially given the age of this PR.
