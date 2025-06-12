From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 15.61.3 -> 15.66.5
Date: Thu, 12 Jun 2025 16:03:07 +0000
Message-ID: <416153.c2967419264@nixpkgs.nixlore.dev>
In-Reply-To: <416153@nixpkgs.nixlore.dev>
References: <416153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416153#issuecomment-2967419264
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Use search.nixos.org to find out what versions 25.05 and 24.11 have. (I saw a difference)
> 2. See the history of the derivation (history button at the top right of the file leads to [`master`/pkgs/applications/networking/remote/teamviewer/default.nix (commits)](https://github.com/NixOS/nixpkgs/commits/master/pkgs/applications/networking/remote/teamviewer/default.nix)
> 3. See that there is one commit (yours) updating from the version 24.11 has to the version 25.05 has. The commit has a link to the PR that merged it, that is the one I linked for you.
> 
> There may be more efficient ways to achieve it, but this works out for me.
> 
> As a bit of more explanation: 25.05 has the same version as unstable, because the last update was before branch-off so it also went into 25.05.

Thanks! I've been lurking around in issues that were relevant to me and have noticed that there seem to be a lot of tools for tracking progress from master -> unstable-small -> unstable -> etc. which I haven't been able to find any reference or documentation for.  Was wondering if this was another one of those tools, though this answers my question!
