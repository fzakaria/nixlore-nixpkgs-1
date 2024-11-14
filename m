From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Command `librewolf` launch tor-browser instead when another `tor-browser --allow-remote` instance exist
Date: Thu, 14 Nov 2024 01:54:10 +0000
Message-ID: <354033.c2475196503@nixpkgs.nixlore.dev>
In-Reply-To: <354033@nixpkgs.nixlore.dev>
References: <354033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354033#issuecomment-2475196503
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an upstream issue. Was supposedly fixed in 13.0, but has a bug report in 14.0 as well.
https://gitlab.torproject.org/tpo/applications/tor-browser/-/issues/42041
https://gitlab.torproject.org/tpo/applications/tor-browser/-/issues/43242
