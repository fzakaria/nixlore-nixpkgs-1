From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: update to latest
Date: Tue, 19 Mar 2024 16:16:02 +0000
Message-ID: <290138.rc1530697882@nixpkgs.nixlore.dev>
In-Reply-To: <290138.rc1530262572@nixpkgs.nixlore.dev>
References: <290138@nixpkgs.nixlore.dev> <290138.rc1530262572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290138#discussion_r1530697882
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

Good catch! To avoid version mismatches, I provided a variable that is assigned the `workerd` version.
cc @ulrikstrid

https://github.com/NixOS/nixpkgs/compare/4982c9b1ba5e5d1b91e9396f359d130a4b54d6fb..4d1ca28f49b891874abe329460e3c24f606cc2bf
