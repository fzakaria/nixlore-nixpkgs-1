From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Thu, 11 Jul 2024 04:35:26 +0000
Message-ID: <302059.c2222010161@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2222010161
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a system update yesterday and found that the new version KWIN + kernel + nvidia will fallback to a very slow software renderer or just doesn't work. `nvidia-drm.fbdev=1` is needed to fix that.
