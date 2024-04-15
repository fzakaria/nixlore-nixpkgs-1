From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME: Updating extension to v46 actually breaks some extensions for GNOME 45
Date: Mon, 15 Apr 2024 11:17:02 +0000
Message-ID: <304236.c2056581362@nixpkgs.nixlore.dev>
In-Reply-To: <304236@nixpkgs.nixlore.dev>
References: <304236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304236#issuecomment-2056581362
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome-shell-extensions` is still on version 45, that package hasn't been updated and so if you're experiencing any problems with system extensions you might have some overrides somewhere.

As for specific extension versions, you can use them through `gnomeXYExtensions` to keep using an older version for older gnome shell. We need better documentation on that front, e.g. https://github.com/NixOS/nixpkgs/issues/271800#issuecomment-1838634887

@msfjarvis If you have the time, dropping 46 from this list will prevent them from being used as default. We probably should not have made that be part of the default set yet, that was a bad miss on my part. Otherwise I'll open a PR when I'm able to.
https://github.com/NixOS/nixpkgs/blob/fde3861f2109c4cd80c5fe6ba3aec827762cdb63/pkgs/desktops/gnome/extensions/default.nix#L70
