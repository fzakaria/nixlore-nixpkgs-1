From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add sphinx immaterial theme at version 12.2
Date: Sun, 29 Sep 2024 11:40:06 +0000
Message-ID: <332047.rc1780023069@nixpkgs.nixlore.dev>
In-Reply-To: <332047.patch.25b13527ffdb@nixpkgs.nixlore.dev>
References: <332047@nixpkgs.nixlore.dev> <332047.patch.25b13527ffdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332047#discussion_r1780023069
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-immaterial/default.nix b/pkgs/development/python-modules/sphinx-immaterial/default.nix

This file is not included in `python-packages.nix`, so it ends up not being used anywhere
