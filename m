From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_rocmPackages.*5.7.1=E2=86=92_6.0.1?=
Date: Mon, 15 Jan 2024 00:33:46 +0000
Message-ID: <280927.c1891133996@nixpkgs.nixlore.dev>
In-Reply-To: <280927@nixpkgs.nixlore.dev>
References: <280927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280927#issuecomment-1891133996
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had to change course and make some life decisions, so ROCm is very low priority for me at the moment, I only really have time for super minor things on github right now.
If somebody wants to make ``rocmPackages_6`` in the meantime, you should for the most part just be able to copy/paste it over to a new folder, and modify some lines on each derivation, change ``all-packages.nix``, etc.
See https://github.com/Madouura/nixpkgs/tree/dev/rocm-rework for some preliminary work I've done if you want to include it.
