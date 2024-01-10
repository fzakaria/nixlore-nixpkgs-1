From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] apptainer: unbreak --nv
Date: Wed, 10 Jan 2024 18:51:55 +0000
Message-ID: <279235.rc1447795730@nixpkgs.nixlore.dev>
In-Reply-To: <279235.rc1445114775@nixpkgs.nixlore.dev>
References: <279235@nixpkgs.nixlore.dev> <279235.rc1445114775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279235#discussion_r1447795730
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix

Actually, this PR didn't introduce the breakage. It turns out I didn't notice `docker run --gpus all` failing on me on nixos-unstable already.

Nonetheless, I removed the updates and opened https://github.com/NixOS/nixpkgs/pull/280087
