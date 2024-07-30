From: "n-sweep" <n-sweep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS Studio hangs in uninterruptible sleep since updating from 23.11
Date: Tue, 30 Jul 2024 15:14:19 +0000
Message-ID: <330149.c2258597959@nixpkgs.nixlore.dev>
In-Reply-To: <330149@nixpkgs.nixlore.dev>
References: <330149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330149#issuecomment-2258597959
X-GitHub-Login: n-sweep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the config steps at https://wiki.archlinux.org/title/Hardware_video_acceleration#Configuring_VA-API unfortunately didn't affect the behavior

> But why would obs show no UI if there is no VAAPI support? This is a weird issue.

I also cannot kill the obs processes once started, they can only be stopped by rebooting
