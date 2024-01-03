From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.legacy_390: fix bug
Date: Wed, 03 Jan 2024 22:48:47 +0000
Message-ID: <277694.rc1441057921@nixpkgs.nixlore.dev>
In-Reply-To: <277694.rc1440430312@nixpkgs.nixlore.dev>
References: <277694@nixpkgs.nixlore.dev> <277694.rc1440430312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277694#discussion_r1441057921
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix

As I just commented we can probably get away with just fixing `340` and `390`, since those are the only affected releases that are in nixpkgs.
