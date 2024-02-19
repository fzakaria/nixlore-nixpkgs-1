From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] napari: 0.4.18 -> 0.4.19
Date: Mon, 19 Feb 2024 09:43:48 +0000
Message-ID: <289733.rc1494274405@nixpkgs.nixlore.dev>
In-Reply-To: <289733.patch.596f50decef0@nixpkgs.nixlore.dev>
References: <289733@nixpkgs.nixlore.dev> <289733.patch.596f50decef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289733#discussion_r1494274405
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix

We can remove `sphinx` from `propagatedBuildInputs`.
https://github.com/napari/napari/commit/cad51af151c0dfc5feca73c8a5c961d69d714e29#diff-fa602a8a75dc9dcc92261bac5f533c2a85e34fcceaff63b3a3a81d9acde2fc52
