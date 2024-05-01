From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Wed, 01 May 2024 07:16:45 +0000
Message-ID: <307833.rc1585964802@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.2a6e74ce5c1d@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.2a6e74ce5c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1585964802
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openimagedenoise/default.nix b/pkgs/development/libraries/openimagedenoise/default.nix

Please consider removing `with lib;` from `meta` as there seems to be a preference to avoid use of `with lib;` with `meta` (see #208242 for details).
