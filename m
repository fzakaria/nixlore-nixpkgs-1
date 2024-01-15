From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Mon, 15 Jan 2024 15:19:54 +0000
Message-ID: <278969.rc1452503425@nixpkgs.nixlore.dev>
In-Reply-To: <278969.rc1452502571@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.rc1452502571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1452503425
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix

Would I need to put anything special in docker's  `daemon.json` to switch to this mechanism?
