From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hidapitester: init at 0.5
Date: Tue, 15 Apr 2025 19:13:18 +0000
Message-ID: <398429.rc2045291767@nixpkgs.nixlore.dev>
In-Reply-To: <398429.patch.9746d9835bba@nixpkgs.nixlore.dev>
References: <398429@nixpkgs.nixlore.dev> <398429.patch.9746d9835bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398429#discussion_r2045291767
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hidapitester/package.nix b/pkgs/by-name/hi/hidapitester/package.nix

nit: would be better to have pname & version, src, postUnpack, env, buildInputs, installPhase, passthru & InstallCheck, then meta. That's generally what other packages do and keeping the layout constant makes it easier to read.
