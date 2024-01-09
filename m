From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ebpf-usb python application
Date: Tue, 09 Jan 2024 03:56:59 +0000
Message-ID: <279488.r1810366191@nixpkgs.nixlore.dev>
In-Reply-To: <279488@nixpkgs.nixlore.dev>
References: <279488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279488#pullrequestreview-1810366191
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename pkgs/by-name/eb/ebpf-usb/default.nix -> pkgs/by-name/eb/ebpf-usb/package.nix

and revert all changes in pkgs/top-level/all-packages.nix

using [by-name](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#name-based-package-directories) doesn't need anything in all-packages.nix
