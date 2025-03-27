From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitbox-bridge: init
Date: Thu, 27 Mar 2025 18:22:05 +0000
Message-ID: <392817.c2759036121@nixpkgs.nixlore.dev>
In-Reply-To: <392817@nixpkgs.nixlore.dev>
References: <392817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817#issuecomment-2759036121
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> after testing it on my NixOS machine and another archlinux machine that runs with nix

Right. NixOS module system knows that we should install udev rules to `/etc` when installing the system, whereas Nix package manager on other distros may just install the rules to existing /lib if we don't explicitly tell it to.
