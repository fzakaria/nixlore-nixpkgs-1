From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bug(wyoming-faster-whisper): ValueError: This CTranslate2 package was not compiled with CUDA support
Date: Mon, 09 Dec 2024 16:53:47 +0000
Message-ID: <363601.c2528705800@nixpkgs.nixlore.dev>
In-Reply-To: <363601@nixpkgs.nixlore.dev>
References: <363601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363601#issuecomment-2528705800
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nvidia_uvm` is indeed loaded:

```
nvidia_drm            139264  46
nvidia_modeset       1671168  25 nvidia_drm
nvidia_uvm           3837952  6
nvidia              77504512  850 nvidia_uvm,nvidia_modeset
video                  77824  2 asus_wmi,nvidia_modeset
backlight              28672  3 video,asus_wmi,nvidia_modeset
```
