From: "samhatter" <samhatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: adding StartupWMClass to .desktop file
Date: Sun, 28 Dec 2025 19:55:33 +0000
Message-ID: <407151.c3695000885@nixpkgs.nixlore.dev>
In-Reply-To: <407151@nixpkgs.nixlore.dev>
References: <407151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407151#issuecomment-3695000885
X-GitHub-Login: samhatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi guys, checking back in on this issue. I see that in September I made a commit attempting to integrate @SuperSandro2000's feedback that I should use the copyDesktopItems hook, but it doesn't copy the desktop file properly if put in the buildFHSEnv. We could put the hook into the inner stdenv and then copy it over to the fhsenv but I don't think that's more idiomatic, so I just pushed over that commit. I also realized that I should make a generic reference to plex-desktop for the Icons field. Let me know if there's something I'm missing wrt the copyDesktopItems hook or if there's anything you guys need to push this PR through.
