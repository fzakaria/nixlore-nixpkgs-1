From: "potjesoep" <potjesoep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 530.41.03 -> 545.29.02
Date: Tue, 31 Oct 2023 23:36:35 +0000
Message-ID: <264614.c1788177563@nixpkgs.nixlore.dev>
In-Reply-To: <264614@nixpkgs.nixlore.dev>
References: <264614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264614#issuecomment-1788177563
X-GitHub-Login: potjesoep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nvidia just released the kernel module as `545.29.03`, I'll check back in a few hours to see if the release version superposition has collapsed. 😛

https://github.com/NVIDIA/open-gpu-kernel-modules/commit/a2f89d6b590cb9ff631b218fb0694a3da5191373

looks like it just collapsed (i happened to be checking it because i was wondering about the version discrepency and noticed they made a new commit with 545.29.02 again)
