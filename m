From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openai: 1.91.0 -> 1.97.0
Date: Thu, 17 Jul 2025 16:42:08 +0000
Message-ID: <420345.rc2213827352@nixpkgs.nixlore.dev>
In-Reply-To: <420345.rc2213820453@nixpkgs.nixlore.dev>
References: <420345@nixpkgs.nixlore.dev> <420345.rc2213820453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420345#discussion_r2213827352
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix

FYI, `with lib` pulls an enormous item into the build and slows things down. So we're all fixing it when we see it.
