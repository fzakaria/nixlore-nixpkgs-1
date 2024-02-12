From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lxc: fix VM network and switch container to networkd
Date: Mon, 12 Feb 2024 12:45:31 +0000
Message-ID: <288123.c1938613504@nixpkgs.nixlore.dev>
In-Reply-To: <288123@nixpkgs.nixlore.dev>
References: <288123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288123#issuecomment-1938613504
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

./nixos/modules/virtualisation/container-config.nix:21:    networking.useHostResolvConf = mkDefault true;

seems to be coming from the base container config, proxmox-lxc also just disables it
