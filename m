From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6.wrapQtAppsHook: add `qtwayland` to `propagatedBuildInputs`
Date: Thu, 31 Oct 2024 01:18:02 +0000
Message-ID: <352419.rc1823656529@nixpkgs.nixlore.dev>
In-Reply-To: <352419.patch.ff6a0848ca80@nixpkgs.nixlore.dev>
References: <352419@nixpkgs.nixlore.dev> <352419.patch.ff6a0848ca80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352419#discussion_r1823656529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix

Shouldn't we fix up the 2nd change when switching to availableOn?
