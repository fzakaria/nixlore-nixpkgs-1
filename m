From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.legacy_390: fix bug
Date: Fri, 05 Jan 2024 09:18:51 +0000
Message-ID: <277694.rc1442652891@nixpkgs.nixlore.dev>
In-Reply-To: <277694.rc1440430312@nixpkgs.nixlore.dev>
References: <277694@nixpkgs.nixlore.dev> <277694.rc1440430312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277694#discussion_r1442652891
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix

It just annoys me to have to change the 340 driver without being able to test it, but https://bbs.archlinux.org/viewtopic.php?pid=2096091#p2096091 says that it works on 340, implying there was an issue with it in the first place, so I suppose yes let's fix it too
