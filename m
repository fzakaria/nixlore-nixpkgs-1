From: "adingbatponder" <adingbatponder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Warning if packages --upgrade cannot happen for the current nixOS version / channel
Date: Sun, 10 Nov 2024 17:03:50 +0000
Message-ID: <355018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355018
X-GitHub-Login: adingbatponder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sudo nixos-rebuild switch --upgrade`

does not yield a message warning that no upgrade is necessarily made to all packages when it is run, when run at a time when is the case that the current OS version, e.g. 23.11, is past the end of support date and so no packages are upgraded any more in the store for that OS version. A useful message could say that some of the packages in the configuration.nix may require a nixOS upgrade first in order to be upgraded at all. A list of affected passages would be optimal.

The issue is important because at boot the warning that the nixOS is out of date shoots past and is not legible (and nixOS is so stable that rebooting may not take place often ) and the consequences for the --upgrade flag are not clear to novices.

![Screenshot_20241110-125151~2](https://github.com/user-attachments/assets/f30b3e57-bbc6-4389-8b83-d1e83fb572e0)


Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355018
