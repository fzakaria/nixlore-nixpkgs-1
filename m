From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xplr: fix desktop file location
Date: Wed, 27 Dec 2023 04:05:16 +0000
Message-ID: <276970.rc1436728685@nixpkgs.nixlore.dev>
In-Reply-To: <276970.rc1436673866@nixpkgs.nixlore.dev>
References: <276970@nixpkgs.nixlore.dev> <276970.rc1436673866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276970#discussion_r1436728685
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

No, packages within `pkgs/by-name` are automatically exported.
