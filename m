From: "arh78750" <arh78750@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_alsa-ucm-conf:_apply_patch_to_fix_SplitPCM:_Dev?= =?utf-8?q?ice_argument_may_not_b=E2=80=A6?=
Date: Mon, 25 Dec 2023 02:20:18 +0000
Message-ID: <272991.c1868670605@nixpkgs.nixlore.dev>
In-Reply-To: <272991@nixpkgs.nixlore.dev>
References: <272991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272991#issuecomment-1868670605
X-GitHub-Login: arh78750
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please forgive my nix noob question. This fixes and issue I currently have with my goxlr. I was able to get this patch and apply it to the nixpkgs in my nix config but because so much depends on alsa it tried to rebuild like half the packages on my system from source. Is there any way for me to somehow apply to patch to the package but let all the other things on the system build with the old version? https://github.com/arh78750/nixosconfig/blob/d3d6f1ad90dfe5d626f9309a927cb93534af7a80/flake.nix#L19 here is where I'm applying the patch.
