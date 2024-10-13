From: "michaelblakeman" <michaelblakeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 13 Oct 2024 08:51:32 +0000
Message-ID: <308097.c2408889395@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2408889395
X-GitHub-Login: michaelblakeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firstly just want to give a huge thanks for putting the work into the source build for Nix, it's way out of my abilities.

I'm getting a crash with this version when trying to use NVENC on my 4080 SUPER, running driver version 560.35.03 and CUDA version 12.6. Screenshot below of the errors that pop up. Software encoding works, but is slow (as expected since it's software encoding). The old ALVR 20.6.1 appimage version works fine using NVENC. [ALVR's suggested ffmpeg NVENC encoding test](https://github.com/alvr-org/ALVR/wiki/FFmpeg-Hardware-Encoding-Testing) works fine on my system, no errors.

Please let me know if you want any further info for troubleshooting, would love to help in any way I can.

![image](https://github.com/user-attachments/assets/a4d74c8c-5f46-44d5-b689-6711750c3b03)
