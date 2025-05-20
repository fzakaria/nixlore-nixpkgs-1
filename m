From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vtk: 9.2.6 -> 9.4.2
Date: Tue, 20 May 2025 07:52:27 +0000
Message-ID: <407910.rc2097244374@nixpkgs.nixlore.dev>
In-Reply-To: <407910.rc2097216456@nixpkgs.nixlore.dev>
References: <407910@nixpkgs.nixlore.dev> <407910.rc2097216456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407910#discussion_r2097244374
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtk/package.nix b/pkgs/by-name/vt/vtk/package.nix

If you want a versioned vtk, then add a 9.4.nix, and remove this package.nix.
If you don't, then remove files in pkgs/development/libraries/vtk.

You current approach to the problem is confusing.  vtk will become 9.4.2 but vtk_9 refers to 9.2.6.
