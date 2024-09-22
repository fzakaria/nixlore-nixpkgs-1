From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Sun, 22 Sep 2024 16:27:57 +0000
Message-ID: <341596.c2366861779@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2366861779
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest lts doesn't has bcachefs support, which is important for installers. Also most often zfsUnstable supports versions newer than lts, so the majority of time it will be newer than the latest lts version. I fixed now the version check to check more careful for mainline kernels: https://github.com/nix-community/srvos/pull/519/files
