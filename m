From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Sun, 09 Jun 2024 08:12:33 +0000
Message-ID: <318210.c2156381492@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2156381492
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried `rm -rf .muse-sounds-manager` and downloaded all Muse Sounds from the beginning again for another time just for good measure. Here's an exact order of what I've tried (only one at a time, uninstalling all other Muse Sounds) and the issue still persists:
- Keys
- Brass
- Guitars Vol. 1
- Choir
- Harp
- Percussion
- Strings
- Woodwinds

So, all of the Muse Sounds available. The terminal logs print out the same error message on the `nixpkgs-unstable` version.
I've also tried each of these with the AppImage version and I can confirm all of these are recognised with no issues.

Is this in some ways related to how [NixOS cannot run dynamically linked executables](https://nix.dev/guides/faq#how-to-run-non-nix-executables)? (This is an uneducated guess from me noticing logs mentioning the dynamic library `libMuseSamplerCoreLib.so`)
