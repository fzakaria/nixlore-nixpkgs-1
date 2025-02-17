From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave: fix vulkan support
Date: Mon, 17 Feb 2025 13:30:44 +0000
Message-ID: <378184.c2663149701@nixpkgs.nixlore.dev>
In-Reply-To: <378184@nixpkgs.nixlore.dev>
References: <378184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378184#issuecomment-2663149701
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rdna3 amdgpu on wayland kde plasma 6.3.0

Actually when I run this PR's brave in xwayland (by unsetting NIXOS_OZONE_WL) the videos do play, but without hardware decoding.
