From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vtk: 9.2.6 -> 9.4.2
Date: Tue, 20 May 2025 08:06:48 +0000
Message-ID: <407910.rc2097273514@nixpkgs.nixlore.dev>
In-Reply-To: <407910.rc2097216456@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev> <407910.rc2097216456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910#discussion_r2097273514
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtk/package.nix b/pkgs/by-name/vt/vtk/package.nix

We need to wait for freecad 1.0.1 which should be compatible with vtk-9.4.2 [408873](https://github.com/NixOS/nixpkgs/pull/408873)

Also, we need fix  elmerfem python312Packages.mayavi f3d
