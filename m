From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD graphical glitch on newer kernels (6.7+)
Date: Sun, 25 Feb 2024 23:38:43 +0000
Message-ID: <284111.c1963103018@nixpkgs.nixlore.dev>
In-Reply-To: <284111@nixpkgs.nixlore.dev>
References: <284111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284111#issuecomment-1963103018
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 3 patches are now upstream, on 6.8-rc5 (which  linux_testing now follows)

Otherwise you can apply them manually: https://gitlab.freedesktop.org/drm/amd/-/issues/3097#note_2267750

@taha-yassine
