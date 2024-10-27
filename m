From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-unwrapped: 1.9 -> 1.10
Date: Sun, 27 Oct 2024 22:15:19 +0000
Message-ID: <351752.r2397638085@nixpkgs.nixlore.dev>
In-Reply-To: <351752@nixpkgs.nixlore.dev>
References: <351752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351752#pullrequestreview-2397638085
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we include `grim`, `brightnessctl` + `pulseaudio` in the `default` of `programs.sway.extraPackages`? They are now part of the default sway config file.
