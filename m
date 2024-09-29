From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Sun, 29 Sep 2024 16:55:11 +0000
Message-ID: <341058.rc1780087041@nixpkgs.nixlore.dev>
In-Reply-To: <341058.rc1761806176@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev> <341058.rc1761806176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#discussion_r1780087041
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualisation-options.nix b/nixos/modules/virtualisation/virtualisation-options.nix

Assertions will work just fine. They're part of the module fixpoint like any other option, so module composition is all you need - no need to go around the module system.
