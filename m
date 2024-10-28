From: "Murazaki" <Murazaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE/SDDM fails to start on NVIDIA proprietary driver v560.35.03 + Kernel 6.11.0 (Could not initialize egl/EGL not available)
Date: Mon, 28 Oct 2024 14:45:03 +0000
Message-ID: <344167.c2441793832@nixpkgs.nixlore.dev>
In-Reply-To: <344167@nixpkgs.nixlore.dev>
References: <344167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344167#issuecomment-2441793832
X-GitHub-Login: Murazaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming using nvidia 565.57.01 is much more stable than previous versions after several hours of running.
Fixed SDDM not booting.
Fixed KDE crash.
No issues with Electron and Firefox (might be due to Firefox update to 131 though).
Games building shaders and running properly on high perfs.
