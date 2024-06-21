From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-vkcapture: install 32bit wrapper
Date: Fri, 21 Jun 2024 13:34:20 +0000
Message-ID: <321493.c2182767338@nixpkgs.nixlore.dev>
In-Reply-To: <321493@nixpkgs.nixlore.dev>
References: <321493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321493#issuecomment-2182767338
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keenanweaver Some notes:
1. FlatPak libs are isolated from the system's libs, you'll need to install and use the FlatPak version of the layer: https://github.com/flathub/org.freedesktop.Platform.VulkanLayer.OBSVkCapture (you CAN use it with system's OBS)
2. Both examples that you used are built for 64-bits and not related to this PR (we're testing `obs-gamecapture32` instead of `obs-gamecapture`).
