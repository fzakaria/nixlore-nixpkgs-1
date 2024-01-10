From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] apptainer: unbreak --nv
Date: Wed, 10 Jan 2024 17:48:36 +0000
Message-ID: <279235.rc1447729383@nixpkgs.nixlore.dev>
In-Reply-To: <279235.rc1445114775@nixpkgs.nixlore.dev>
References: <279235@nixpkgs.nixlore.dev> <279235.rc1445114775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279235#discussion_r1447729383
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix

Github codesearch shows the message could've come from containerd. I thought containerd was somehow separate from docker? Anyway, hoping someone more experienced with the OCI can handle this
