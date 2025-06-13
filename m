From: "frozolotl" <frozolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 2.15.0 -> 2.16.1
Date: Fri, 13 Jun 2025 16:49:00 +0000
Message-ID: <416324.c2970950012@nixpkgs.nixlore.dev>
In-Reply-To: <416324@nixpkgs.nixlore.dev>
References: <416324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416324#issuecomment-2970950012
X-GitHub-Login: frozolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update seems to work fine overall, but running `libwacom-list-local-devices` causes a segmentation fault _after_ printing the devices.
I fixed this issue in the not-yet-merged https://github.com/linuxwacom/libwacom/pull/885.
