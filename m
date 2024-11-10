From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Sun, 10 Nov 2024 23:55:58 +0000
Message-ID: <354936.c2466994696@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2466994696
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you happen to have an iGPU generation that is supported in VPL only via MFX, please tell us whether this works so that we can make the regular ffmpeg use VPL instead of MFX too. (Ideally test it there too if you can.)

Can't say I know much about the different APIs. Mine is a 10th gen Intel CPU. [According to this](https://www.intel.com/content/www/us/en/docs/onevpl/upgrade-from-msdk/2023-1/onevpl-hardware-support-details.html), that would fall under classic mfx I guess?
