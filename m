From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TETR.IO (PLUS) - "WebGL crashes" when showing tooltips
Date: Sun, 05 May 2024 15:46:59 +0000
Message-ID: <309293.c2094856797@nixpkgs.nixlore.dev>
In-Reply-To: <309293@nixpkgs.nixlore.dev>
References: <309293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309293#issuecomment-2094856797
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New info: installing from the `23.11` repo, **which is on TETR.IO v8**, works fine. [tetrio_flatpak](https://github.com/axtloss/tetrio_flatpak) is also on v8 (or that's what it installed for me. I'll see if I can get it to download v9). I'm thinking maybe it could be a v9 problem instead of a problem with the package on the NixOS repos?

I still think it's worth looking into just in case it is. If the issue ends up being TETR.IO v9, I might try to contact osk (TETR.IO dev) about it.

Can anyone outside NixOS try TETR.IO v9 on their machine?
