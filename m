From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Mon, 15 Jan 2024 15:21:10 +0000
Message-ID: <278969.rc1452504779@nixpkgs.nixlore.dev>
In-Reply-To: <278969.rc1452502571@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev> <278969.rc1452502571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#discussion_r1452504779
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/default.nix

"hook" is a bit of an overloaded term, but what I was referring to yes: https://github.com/cncf-tags/container-device-interface/blob/2ae6e1ae8452cbbfac0ed66a03198547a9874475/SPEC.md#oci-edits.

This is the "hooks" section of the CDI configuration.
