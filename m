From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: enable venus and DRM native context support
Date: Tue, 25 Feb 2025 05:38:21 +0000
Message-ID: <382283.c2680645916@nixpkgs.nixlore.dev>
In-Reply-To: <382283@nixpkgs.nixlore.dev>
References: <382283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382283#issuecomment-2680645916
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Native context is untested because I didn't want to hunt down appropriately patched QEMU and Mesa versions.

I do happen to have such a setup lying around (https://codeberg.org/kuruczgy/aarch64-gaming/commit/8e50a5d7fd17dc9ae083f5b59cd5f02a882a969e1d86e6f92dd81891cb23c487), so I tested it, drm native context seems to work well with this PR :+1: (system: aarch64, Snapdragon X Elite)

![sc](https://github.com/user-attachments/assets/04fdda2b-79e6-4ecb-8b5c-3b980c8a221f)
