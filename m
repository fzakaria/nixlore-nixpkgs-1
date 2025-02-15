From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod, linux_xanmod_latest: 2025-02-09
Date: Sat, 15 Feb 2025 10:15:56 +0000
Message-ID: <381723.c2660855178@nixpkgs.nixlore.dev>
In-Reply-To: <381723@nixpkgs.nixlore.dev>
References: <381723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381723#issuecomment-2660855178
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah that sounds like an Nvidia problem. Check the journal!

The jounral indicates that it's a combination of [Ryzen - Freeze on shutdown, reboot and suspend](https://wiki.archlinux.org/title/Ryzen#Freeze_on_shutdown,_reboot_and_suspend) and the infamous [amdgpu flip_done timed out error](https://gitlab.freedesktop.org/drm/amd/-/issues/2950), but I haven't encountered the issue again after updating the Nvidia driver 🤔

Perhaps Nvidia is just a red herring and it's all purely AMD-related, but I'll keep an eye out for this.
