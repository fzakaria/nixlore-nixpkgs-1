From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vtk: 9.2.6 -> 9.4.2
Date: Tue, 20 May 2025 07:58:23 +0000
Message-ID: <407910.rc2097255797@nixpkgs.nixlore.dev>
In-Reply-To: <407910.rc2097216456@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev> <407910.rc2097216456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910#discussion_r2097255797
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtk/package.nix b/pkgs/by-name/vt/vtk/package.nix

We can rename vtk_9 to vtk_9_2.
With this pr, the only package that reuquire vtk_9_2 is f3d.
After f3d migrate from vtk_9_2 to vtk, there will be no package depend on vtk_9_2, and we can safely remove vtk_9_2 and its variant in all-packages
