From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Tue, 01 Oct 2024 12:22:54 +0000
Message-ID: <341058.rc1782671254@nixpkgs.nixlore.dev>
In-Reply-To: <341058.rc1761806176@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev> <341058.rc1761806176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#discussion_r1782671254
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualisation-options.nix b/nixos/modules/virtualisation/virtualisation-options.nix

> Assertions will work just fine. 

Yes, this was to explain why the fine contained modules, as opposed to just the options as i.e. lib/nixos/systemd-unit-options.nix did. :)
