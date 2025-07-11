From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.5.1.2550 -> 6.5.3.2773
Date: Fri, 11 Jul 2025 18:05:38 +0000
Message-ID: <422532.c3063246677@nixpkgs.nixlore.dev>
In-Reply-To: <422532@nixpkgs.nixlore.dev>
References: <422532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422532#issuecomment-3063246677
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Clearing the environment variable `LANG` (cf. #410244 ) in `extraPreBwrapCmds` seems no longer necessary: In my test, the settings dialog looks nice and usable even with `LANG=de_DE.UTF-8`.
> 
> Clearing the environment variable `QT_PLUGIN_PATH` (cf. #116355 ) in `extraPreBwrapCmds` seems no longer necessary: The "Participants" dialog box looks OK, also the list of chat participants (which was previously also broken with `QT_PLUGIN_PATH`). However, I can only speak for Plasma5/X11.

@Yarny0 maybe you can open a PR for these changes?
