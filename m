From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Sat, 21 Sep 2024 09:58:39 +0000
Message-ID: <341219.c2365128239@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2365128239
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of the files it's complaining about, I have in `/run/opengl-driver/lib/`
- `libnvidia-nvvm.so`
- `libnvidia-nvvm.so.1`
- `libnvidia-nvvm.so.560.35.03`
- `libGLESv2_nvidia.so`
- `libGLESv2_nvidia.so.1`
- `libGLESv2_nvidia.so.560.35.03`

They're all symlinks to files in `/nix/store/fpjnlk1rsnz1avmq15ibf7njwmvpfagx-nvidia-x11-560.35.03-6.6.50/`
