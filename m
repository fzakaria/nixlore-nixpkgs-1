From: "ilya-epifanov" <ilya-epifanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.latest: 565.77 -> 575.57.08
Date: Tue, 10 Jun 2025 14:25:28 +0000
Message-ID: <412157.c2959466812@nixpkgs.nixlore.dev>
In-Reply-To: <412157@nixpkgs.nixlore.dev>
References: <412157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412157#issuecomment-2959466812
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI https://github.com/NVIDIA/open-gpu-kernel-modules/issues/878

It also affects my setup.
I can't run prusa-slicer (uses Xwayland), KiCad with Xwayland (wayland works), bitwig-studio.

EDIT: seems unrelated, bisecting nixpkgs now
