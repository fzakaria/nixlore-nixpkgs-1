From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: count naming collisions only for the last three shell versions
Date: Tue, 28 May 2024 14:57:50 +0000
Message-ID: <314893.c2135444889@nixpkgs.nixlore.dev>
In-Reply-To: <314893@nixpkgs.nixlore.dev>
References: <314893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314893#issuecomment-2135444889
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The best practice for renames is adding an alias first and then replacing it with a throw in the next cycle (see the aliases section in default.nix).

Can the newer extension (e.g. `floating-dock-2`) use the name that the older extension used (e.g. `floating-dock`)?

Edit: ah I noticed that `floating-dock` and `floating-dock-2` are completely different extension, I guess it would be better to use the name it was.
