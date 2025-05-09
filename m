From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove python = python3
Date: Fri, 09 May 2025 15:35:14 +0000
Message-ID: <405470.rc2081947797@nixpkgs.nixlore.dev>
In-Reply-To: <405470.rc2081774684@nixpkgs.nixlore.dev>
References: <405470@nixpkgs.nixlore.dev> <405470.rc2081774684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405470#discussion_r2081947797
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

that's not possible, changing the packages but not python-packages results in `error: function 'anonymous lambda' called with unexpected argument 'python'`
