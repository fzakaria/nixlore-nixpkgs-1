From: "GsakuL" <GsakuL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: render/ui problems with Librewolf
Date: Mon, 19 May 2025 09:34:32 +0000
Message-ID: <408400.c2890333336@nixpkgs.nixlore.dev>
In-Reply-To: <408400@nixpkgs.nixlore.dev>
References: <408400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408400#issuecomment-2890333336
X-GitHub-Login: GsakuL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i checked out the other issue, without updating my flake/config:
- using ` thunderbin-bin` lets me open Thunderbird menu
- but using ` librewolf-bin` still has the exact same issues
  - and it even closed/removed all tabs in all windows except the pinned ones

this leads me to believe, its indeed unrelated, and possibly a problem with the app itself (and not window/displaymanager related) be it Librewolf or the Firefox codebase.
I.e. something got refactored/changed, and it messed up the profile - but that does not really explain why it "fixes" itslef if going back far enough, until it breaks again.

I did not have time yet to try to reset my librewolf default profile. I'd need to go back and backup the extensions (to avoid broken extension-folders) and potentially other stuff that is not nix-/dotfile-configurable
