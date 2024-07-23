From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting SDDM/KDE Plasma 6 on NVIDIA proprietary driver crashes
Date: Tue, 23 Jul 2024 09:02:12 +0000
Message-ID: <323396.c2244654696@nixpkgs.nixlore.dev>
In-Reply-To: <323396@nixpkgs.nixlore.dev>
References: <323396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323396#issuecomment-2244654696
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there a separate issue for sddm starting with black screen and cursor ? Turning off hybrid mode with `hardware.graphics.package = config.hardware.nvidia.package;` is not even really an option in my laptop because of how the various video output ports are wired. This has been happening ever since I upgraded to plasma6. `hardware.nvidia.modesetting.enable = true;` also doesn't help. Lightdm works fine.
Edit: I guess https://github.com/NixOS/nixpkgs/issues/311450 is the main issue for that problem, nevermind.
