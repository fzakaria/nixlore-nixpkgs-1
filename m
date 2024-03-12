From: "pfzetto" <pfzetto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: drm:amdgpu_device_ip_resume_phase2 fails on suspend/resume
Date: Tue, 12 Mar 2024 15:13:11 +0000
Message-ID: <287586.c1991887521@nixpkgs.nixlore.dev>
In-Reply-To: <287586@nixpkgs.nixlore.dev>
References: <287586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287586#issuecomment-1991887521
X-GitHub-Login: pfzetto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks,
I've updated the BIOS to the latest version and tried your fixes.
Sadly it didn't help. The PC wakes up and displays the last image, but is completely frozen (even when just using the tty).
I think I will just disable hibernation and suspend until I have the time to recompile the kernel with the amdgpu patch.
