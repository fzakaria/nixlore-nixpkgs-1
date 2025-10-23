From: "Wayne6530" <Wayne6530@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Invisible window on GNOME Wayland
Date: Thu, 23 Oct 2025 06:45:42 +0000
Message-ID: <404160.c3435408517@nixpkgs.nixlore.dev>
In-Reply-To: <404160@nixpkgs.nixlore.dev>
References: <404160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404160#issuecomment-3435408517
X-GitHub-Login: Wayne6530
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be related to the NVIDIA driver. I was able to work around it using the NVIDIA 550 driver (which worked fine for me), but after being forced to upgrade to driver 580, the issue came back.

Switching back to X11 is another option, but I need to stay on Wayland because I'm using a 4K high-DPI display—X11’s fractional scaling makes everything blurry.

As a temporary workaround, you can launch VS Code with the `--disable-gpu` flag to force CPU-based rendering. This lets VS Code run normally under Wayland. Hope this helps anyone running into the same issue!
