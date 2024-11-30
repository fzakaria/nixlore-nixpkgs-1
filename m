From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad-qt6: Qt6 version (with wayland per default)
Date: Sat, 30 Nov 2024 19:35:43 +0000
Message-ID: <360531.c2509167376@nixpkgs.nixlore.dev>
In-Reply-To: <360531@nixpkgs.nixlore.dev>
References: <360531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360531#issuecomment-2509167376
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it appears I have to follow this guideline, but it doesn't seem to work yet... https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions.

Using `default.nix` or `package.nix` as a "wrapper" that does `callPackage` for the variants makes it not find the package at all...

EDIT: I just gave up on that paradigm and made the derivation multi-Qt, while keeping it identical to the current package for the Qt5 variant.
