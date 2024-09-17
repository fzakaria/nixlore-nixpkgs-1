From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Tue, 17 Sep 2024 07:45:53 +0000
Message-ID: <341058.rc1762564259@nixpkgs.nixlore.dev>
In-Reply-To: <341058.rc1761806176@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev> <341058.rc1761806176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#discussion_r1762564259
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualisation-options.nix b/nixos/modules/virtualisation/virtualisation-options.nix

The idea was to be able to pick options from `virtualisation-options.nix` as needed per module - similar to how `lib/nixos/systemd-unit-options.nix`. 

I then switched to an attrset of modules instead of options to be able to use assertions. Suppose we could move those to the options check function if an attrset of options would be preferable for some reasons.
