From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_latest.nvidiaPackages.{stable,latest,beta}: fix build
Date: Fri, 24 Jan 2025 08:02:19 +0000
Message-ID: <375838.c2611896461@nixpkgs.nixlore.dev>
In-Reply-To: <375838@nixpkgs.nixlore.dev>
References: <375838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375838#issuecomment-2611896461
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the patches might already be available in the 570 drivers?

See: https://developer.download.nvidia.com/compute/cuda/repos/fedora41/x86_64/

Would there be any way to overlay the Nvidia packages to use these announced drivers? Lots of fixes are present including multi monitor VRR and possibly the fix for 6.13
