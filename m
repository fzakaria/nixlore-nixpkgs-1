From: "Lassebq" <Lassebq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium applications have EGL errors and graphical glitches when using Ozone Wayland
Date: Mon, 25 Nov 2024 16:37:12 +0000
Message-ID: <334175.c2498506923@nixpkgs.nixlore.dev>
In-Reply-To: <334175@nixpkgs.nixlore.dev>
References: <334175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334175#issuecomment-2498506923
X-GitHub-Login: Lassebq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming from Arch and Alpine. Same issue here. I'm using AMDGPU and I915. Disabling Intel iGPU in BIOS makes the problem go away, however I still use it for older VGA/DVI only monitor.
The issue affects both chromium and electron. The only difference to my case was the graphical corruptions were much more severe
