From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pymc: 5.10.3 -> 5.10.4
Date: Sat, 17 Feb 2024 15:26:09 +0000
Message-ID: <288766.rc1493356548@nixpkgs.nixlore.dev>
In-Reply-To: <288766.rc1489799336@nixpkgs.nixlore.dev>
References: <288766@nixpkgs.nixlore.dev> <288766.rc1489799336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288766#discussion_r1493356548
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix

The failing dependencies on x86_64-linux don't seem convincing, I trust the nixpkgs-review more. Let's merge and keep an eye on hydra
