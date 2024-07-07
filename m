From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.f3d: 2.4.0 -> 2.5.0
Date: Sun, 07 Jul 2024 21:28:19 +0000
Message-ID: <324022.c2212582253@nixpkgs.nixlore.dev>
In-Reply-To: <324022@nixpkgs.nixlore.dev>
References: <324022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324022#issuecomment-2212582253
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still don't quite understand how it works. But maybe we should add f3d-headless and vtk-egl in all-packages.nix. It's too late for me now, I have to sleep.

Looks like standalone f3d application does not cooperate so well with the functions of the library in terms of egl and wayland. With your patch to cmake, f3d runs in xwayland (in Hyprland), and only renders a blank window.
