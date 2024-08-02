From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpodder2go: init at 0.2.0
Date: Fri, 02 Aug 2024 03:22:40 +0000
Message-ID: <331658.rc1701148928@nixpkgs.nixlore.dev>
In-Reply-To: <331658@nixpkgs.nixlore.dev>
References: <331658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331658#discussion_r1701148928
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpodder2go/default.nix b/pkgs/applications/misc/gpodder2go/default.nix

This needs to go in `pkgs/by-name`
Also, please ensure this builds by running `nix-build -A gpodder2go` in the root of the nixpkgs clone
