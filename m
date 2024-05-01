From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.manga-reader: init at unstable-2024-03-17
Date: Wed, 01 May 2024 10:08:37 +0000
Message-ID: <298932.r2033407811@nixpkgs.nixlore.dev>
In-Reply-To: <298932@nixpkgs.nixlore.dev>
References: <298932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298932#pullrequestreview-2033407811
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot for submitting this!  :purple_heart: 
The merge conflict needs to be addressed, for instance by rebasing, and it would be nice to run the [RFC166] autoformatter:
```
nix-shell -I nixpkgs=. -p nixfmt-rfc-style --run nixfmt pkgs/applications/video/mpv/scripts/manga-reader.nix
```
[RFC166]: https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md
