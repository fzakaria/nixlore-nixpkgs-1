From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Mon, 15 Jan 2024 15:22:25 +0000
Message-ID: <278969.rc1452506068@nixpkgs.nixlore.dev>
In-Reply-To: <278969.rc1452502571@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.rc1452502571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1452506068
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix

> Would I need to put anything special in docker's daemon.json to switch to this mechanism?

Not sure about Docker, I think it already inspects `/etc/cdi` as podman does, so in theory all you'd need to do is to populate `/etc/cdi` with the CDI configuration file(s).
