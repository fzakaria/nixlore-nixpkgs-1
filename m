From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_agda_2.7.0.1_=E2=86=92_2.8.0-rc3?=
Date: Thu, 26 Jun 2025 01:36:59 +0000
Message-ID: <417293.c3006733241@nixpkgs.nixlore.dev>
In-Reply-To: <417293@nixpkgs.nixlore.dev>
References: <417293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417293#issuecomment-3006733241
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agda will be updated with the rest of the Haskell package set as part of the [haskell-updates workflow](https://github.com/NixOS/nixpkgs/blob/haskell-updates/pkgs/development/haskell-modules/HACKING.md) after 2.8.0 is released. We typically don't include release candidates in nixpkgs without good reason.

Note that the update will require some changes to the installation phase following https://github.com/agda/agda/pull/7719 and https://github.com/agda/agda/pull/7932 (assuming that gets merged).
