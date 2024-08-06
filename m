From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Limited number of Nextcloud apps available
Date: Tue, 06 Aug 2024 18:06:45 +0000
Message-ID: <332780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332780
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The available Nextcloud apps are restricted by https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/nextcloud/packages/nextcloud-apps.json and https://github.com/NixOS/nixpkgs/blob/eec16b48aa9e98c64b4fdd4a564092ea03a9c8a8/pkgs/servers/nextcloud/packages/generate.sh#L11, but I fail to understand the reason why.

Only making a few apps available makes it a lot harder to install apps outside of those.

If it is for the licenses, then those could be automatically translated from the licenses available in https://github.com/helsinki-systems/nc4nix/blob/main/29.json (I'd be willing to help with that).

CC @dotlambda @Ma27 @pyrox0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332780
