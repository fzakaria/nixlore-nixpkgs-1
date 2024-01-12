From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Fri, 12 Jan 2024 15:14:18 +0000
Message-ID: <278969.rc1450587560@nixpkgs.nixlore.dev>
In-Reply-To: <278969.rc1449169806@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.rc1449169806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1450587560
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix

I see. The patch approach seems better than the substitutions I'm doing here. Looks like the remaining issue is the runc/crun crash. I believe this is the same issue you also encountered in https://github.com/NixOS/nixpkgs/pull/279235#discussion_r1445562998. Not being able to get any useful information out of `--debug` mode certainly makes this somewhat tricky to figure out.
