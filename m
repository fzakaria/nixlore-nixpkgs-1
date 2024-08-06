From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Tue, 06 Aug 2024 17:20:50 +0000
Message-ID: <332350.c2271777269@nixpkgs.nixlore.dev>
In-Reply-To: <332350@nixpkgs.nixlore.dev>
References: <332350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332350#issuecomment-2271777269
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got this slightly different error log building a custom open version of 550.78 for 6.10.3 :

Same problem, except its affecting the versions of the drivers included with the 24.05 release.

You can either downgrade the kernel to a lower version, or use the `nvidiaPackages.mkDriver` helper to get a newer version of the driver.

See https://discourse.nixos.org/t/builder-for-nvidia-x11-550-78-6-10-drv-failed-with-exit-code-2/49360
