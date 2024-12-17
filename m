From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: add nvidia_dc_565 drivers
Date: Tue, 17 Dec 2024 20:22:15 +0000
Message-ID: <363367.rc1889167342@nixpkgs.nixlore.dev>
In-Reply-To: <363367.patch.843f154ff160@nixpkgs.nixlore.dev>
References: <363367@nixpkgs.nixlore.dev> <363367.patch.843f154ff160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363367#discussion_r1889167342
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix

Definitely don't format this file; it isn't owned by just the nvidia driver.

At best you can use it to ensure the added code is formatted correctly, but leave the other code unchanged,
