From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: init LACT module
Date: Fri, 14 Jun 2024 00:01:45 +0000
Message-ID: <317611.c2166978842@nixpkgs.nixlore.dev>
In-Reply-To: <317611@nixpkgs.nixlore.dev>
References: <317611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317611#issuecomment-2166978842
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens [My own module](https://codeberg.org/PopeRigby/nixos/src/branch/main/modules/nixos/services/lact/default.nix) implements a few more things, like allowing you to configure it through Nix, allowing you to enable GPU overclocking, and setting the systemd unit's niceness level, like is done upstream. You're welcome to integrate it.
