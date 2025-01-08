From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Wed, 08 Jan 2025 22:27:33 +0000
Message-ID: <368739.c2578795020@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2578795020
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure what exactly and how exactly `nix-shell` pins, but anything built from Nixpkgs will end up in the store (and things installed via `pip` into ` venv` are presumable in `/home/`)

`--optimise` create hardlinks, maybe you have done something right.

I guess in the worst case you can unpin and GC your shells, then update the system, then rebuild the shells, should work.
