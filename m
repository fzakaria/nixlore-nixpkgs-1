From: "balintbarna" <balintbarna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Sat, 31 May 2025 17:45:43 +0000
Message-ID: <359680.c2925497510@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2925497510
X-GitHub-Login: balintbarna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I was able to confirm that the issue is fixed on NixOS 25.05. I'm playing Skyrim VR with the Quest 2 running on my ultraportable Linux laptop with the integrated Radeon 780M over wireless streaming on both ends. The visual fidelity with my setup is definitely on the low end but it works.

ALVR version 20.13 on both systems. Native resolution, (up to) 120 Hz, HEVC encoding with high foveation and speed preset. Enabled adaptive bitrate, client side upscaling and linux async reprojection, though not sure if it helps. Most other settings are on default. I will also experiment with a lower resolution and the client side upscaling.

TLDR: fixed
