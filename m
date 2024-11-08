From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: switch to apple-sdk_13
Date: Fri, 08 Nov 2024 22:04:40 +0000
Message-ID: <351778.rc1835102554@nixpkgs.nixlore.dev>
In-Reply-To: <351778.rc1831825490@nixpkgs.nixlore.dev>
References: <351778@nixpkgs.nixlore.dev> <351778.rc1831825490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351778#discussion_r1835102554
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix

Added USE_MPS. Now if someone doesn't one MPS it is also easy to disable it using overrideAttrs
