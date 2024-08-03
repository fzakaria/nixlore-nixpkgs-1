From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alpaca-proxy: init at 2.0.9
Date: Sat, 03 Aug 2024 21:56:14 +0000
Message-ID: <332058.rc1702916314@nixpkgs.nixlore.dev>
In-Reply-To: <332058.r2217219977@nixpkgs.nixlore.dev>
References: <332058@nixpkgs.nixlore.dev> <332058.r2217219977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332058#discussion_r1702916314
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/alpaca-proxy/default.nix b/pkgs/tools/networking/alpaca-proxy/default.nix

Please move this file to `pkgs/by-name/al/alpaca-proxy/package.nix` as the project is moving away from the category directories towards `pkgs/by-name` for details please see https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
