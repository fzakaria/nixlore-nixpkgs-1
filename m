From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: no option to build mpv with jack support?
Date: Wed, 07 Aug 2024 13:37:14 +0000
Message-ID: <332845.c2273497173@nixpkgs.nixlore.dev>
In-Reply-To: <332845@nixpkgs.nixlore.dev>
References: <332845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332845#issuecomment-2273497173
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no capability for _packages_ in nixpkgs to inspect NixOS modules at the moment.
If there was some `programs.mpv.*` options then that'd be possible, but no one's written an mpv NixOS module in the repo yet.
