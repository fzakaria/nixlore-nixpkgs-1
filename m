From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optinix: init at 0.1.1
Date: Sat, 20 Jul 2024 12:29:02 +0000
Message-ID: <326261.rc1685421178@nixpkgs.nixlore.dev>
In-Reply-To: <326261.r2189973610@nixpkgs.nixlore.dev>
References: <326261@nixpkgs.nixlore.dev> <326261.r2189973610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326261#discussion_r1685421178
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/optinix/default.nix b/pkgs/tools/misc/optinix/default.nix

Please move this file to `pkgs/by-name/op/optinix/package.nix`, it's the new way of managing packages. For details please refer to https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md.
