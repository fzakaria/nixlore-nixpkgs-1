From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cinnamon: Unbreak sessionPath option
Date: Sat, 23 Dec 2023 13:07:25 +0000
Message-ID: <276060.c1868291253@nixpkgs.nixlore.dev>
In-Reply-To: <276060@nixpkgs.nixlore.dev>
References: <276060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276060#issuecomment-1868291253
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I don't have ideas this time,

probably we should check if the applet knows these variables, try edit `~/.local/share/cinnamon/applets/gpaste-reloaded@feuerfuchs.eu/applet.js`, and apply the following patch

https://github.com/bobby285271/cinnamon-spices-applets/commit/d0482e11b7d536344aaa0e5e8e924071093df9a0

and restart cinnamon / re-add the applet and see what journal says?
