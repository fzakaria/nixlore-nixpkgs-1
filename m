From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 31 Jan 2025 11:35:04 +0000
Message-ID: <368739.c2626995629@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2626995629
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> USB stick

From experience, medium-term use of USB-drive-carried OS on a laptop works best if the drive is almost-flush with the port. Boot medium sticking out blocks some usecases and adds breakage risks. With an almost-sunk USB drive I could suspend-to-RAM and throw the laptop into the padded backpack pocket like normal.

Obviously, update speeds will not be good.

> lot of hulls?

I have been in a situation where a specific 2.5'' HDD was usable with some laptops but not the others based on the physical/geometrical shape/size of the hull/external body of the laptops in question, and not based on anything like interface compatibility (everything was SATA, everything was fine, except that the failure to install some part of the bottom cover was not fine).

I meant that interface compatibility is not an issue for storage, but availability of enough space to fit the drive is.

> simply delete the sqlite file

Well, if you do, Nix will no longer be sure which files are valid and which are there after an unsuccesful attempt to build something locally. Nix not knowing which paths are valid / fully built — this is not a good situation.
