From: "Thomas Lachaux" <21559770+ThomasLachaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnomeExtensions: auto-update
Date: Fri, 04 Dec 2026 00:55:59 +0000
Message-ID: <597284.patch.51061770d5e2@nixpkgs.nixlore.dev>
In-Reply-To: <597284@nixpkgs.nixlore.dev>
References: <597284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597284/commits/51061770d5e2c9572f2935900a254566af8a631e
X-GitHub-Login: ThomasLachaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204005559.jIJpqPLaVuhOlm41j7qXkp9bDIvn-JdrucWcvXcv6CA@z>

- Ran ./pkgs/desktops/gnome/extensions/update-extensions.py
- Fixed bluetooth-battery name conflict. bluetooth-battery@gra4ev is the
  new extension, so suffixed with '-2'
---
 .../desktops/gnome/extensions/collisions.json |   4 +
 .../gnome/extensions/extensionRenames.nix     |   3 +
 .../desktops/gnome/extensions/extensions.json | 792 +++++++++++-------
 3 files changed, 483 insertions(+), 316 deletions(-)

[nixlore: this patch is 1236500 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/51061770d5e2c9572f2935900a254566af8a631e.patch
