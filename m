From: "nakibrayane" <nakibrayane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sat, 21 Jun 2025 09:54:19 +0000
Message-ID: <287923.c2993494679@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2993494679
X-GitHub-Login: nakibrayane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With all that said, if you already though of a nice ux to open just one port of the two feel free to share.

I think that defining two options is the best approach here: `openWebUIPort` and `openTorrentingPort`.
