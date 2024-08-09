From: "xevrem" <xevrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreWolf is missing some settings
Date: Fri, 09 Aug 2024 17:04:05 +0000
Message-ID: <300107.c2278374894@nixpkgs.nixlore.dev>
In-Reply-To: <300107@nixpkgs.nixlore.dev>
References: <300107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300107#issuecomment-2278374894
X-GitHub-Login: xevrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from a cursory parusal of the librewolf nix files, this is -NOT- librewolf. Its basically a hacked together variant of mozilla firefox. i.e., its not actually constructed from a core librewolf build... its not even mentioned on the librewolf.net page as a supported version...

If you want Librewolf on nix, use the flatpak. This needs to be built from the ground up as librewolf to be sure it meets the intent.
