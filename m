From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [WIP] noto-fonts: build from source
Date: Sun, 04 Aug 2024 17:39:43 +0000
Message-ID: <331341.rc1703317510@nixpkgs.nixlore.dev>
In-Reply-To: <331341.rc1699120351@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev> <331341.rc1699120351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341#discussion_r1703317510
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix

Not sure this change is a great idea, I know e.g. some browsers use skia. Changing this package over a font seems backwards to me.
