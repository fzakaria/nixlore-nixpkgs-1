From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: switch to apple-sdk_13
Date: Wed, 06 Nov 2024 23:10:29 +0000
Message-ID: <351778.rc1831825490@nixpkgs.nixlore.dev>
In-Reply-To: <351778.patch.61220d768de8@nixpkgs.nixlore.dev>
References: <351778@nixpkgs.nixlore.dev> <351778.patch.61220d768de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351778#discussion_r1831825490
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix

Wdyt about an explicit `USE_MPS = true`?
