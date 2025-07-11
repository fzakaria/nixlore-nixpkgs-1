From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/device-tree: support out-of-tree device
Date: Fri, 11 Jul 2025 11:09:46 +0000
Message-ID: <403746.c3061846228@nixpkgs.nixlore.dev>
In-Reply-To: <403746@nixpkgs.nixlore.dev>
References: <403746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403746#issuecomment-3061846228
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @K900 may i have you attention on this pr.
Keeping *.dtsi file adds up 26M to linux^dev (from 779M to 805M). However the benefical is obviouse for supporting out-of-tree boards. In fact the device-tree module is making use of those dtc include header files under linux^dev. https://github.com/NixOS/nixpkgs/blob/88983d4b665fb491861005137ce2b11a9f89f203/nixos/modules/hardware/device-tree.nix#L92-L108
It's also reasonable to keep those *.dtsi file.
