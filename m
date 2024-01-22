From: "orbea" <orbea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rmg: License Violation
Date: Mon, 22 Jan 2024 00:37:00 +0000
Message-ID: <282736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282736
X-GitHub-Login: orbea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There is a license violation in the [rmg](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/rm/rmg) package.

### Additional context
The package contains the code for [mupen64plus-video-angrylion-plus](https://github.com/Rosalie241/RMG/blob/master/Source/3rdParty/mupen64plus-video-angrylion-plus/MAME%20License.txt) under the old MAME license which is non-commercial and incompatible with the GPL code in the rest of the program.

I tried to notify upstream, but that didn't seem to go well...

https://github.com/Rosalie241/RMG/issues/215

### Notify maintainers

@slam-bert

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282736
