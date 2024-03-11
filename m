From: "Cosmius" <Cosmius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `virt-manager` cannot save preference since nixpkgs-23.11-darwin on macOS
Date: Mon, 11 Mar 2024 05:36:12 +0000
Message-ID: <294640.c1987666137@nixpkgs.nixlore.dev>
In-Reply-To: <294640@nixpkgs.nixlore.dev>
References: <294640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294640#issuecomment-1987666137
X-GitHub-Login: Cosmius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot! It worked with `GSETTINGS_BACKEND=keyfile`! I don't know much about gnome stuffs.

And you are right, macOS does not have dbus running.
But it seems the previous build did not use this approach, since the preferences of old build are not loaded.🤔
Since it worked magically(?) before, I think there might be a solution other than import the whole thing of older version.
