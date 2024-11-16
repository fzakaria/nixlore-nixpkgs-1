From: "antoniocorbi" <antoniocorbi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] AMD GPUs and NixOS - 'Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)'.
Date: Sat, 16 Nov 2024 12:29:52 +0000
Message-ID: <343806.c2480544764@nixpkgs.nixlore.dev>
In-Reply-To: <343806@nixpkgs.nixlore.dev>
References: <343806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343806#issuecomment-2480544764
X-GitHub-Login: antoniocorbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

I use NixOS with a mix from stable + unstable pkgs.

I have this video card from AMD:

`03:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Ellesmere [Radeon RX 470/480/570/570X/580/580X/590] (rev ef)`

My main 'desktop' works ok and is based on swayfx (0.4) but I'm also experimenting this problem when trying to launch sway-1.10 or hyprland from unstable.

Is there a fix for this or if we update to 24.11 when it is available will experiment  the same problem, I mean if I want to use sway-1.10 by then 'stable'?
