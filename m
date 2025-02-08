From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rog-control-center: fix libxkbcommon.so not found crash, and more issues to be solved
Date: Sat, 08 Feb 2025 14:44:32 +0000
Message-ID: <380250.c2645748445@nixpkgs.nixlore.dev>
In-Reply-To: <380250@nixpkgs.nixlore.dev>
References: <380250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380250#issuecomment-2645748445
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be honest, I'm kind of done with this package. It's just a big mess all around, and the features I need from it can be achieved with an udev rule.

Indeed.

At least the asus-nb-wmi module is still working. LED modes and fan curve features are unaffected, and we can configure most other stuff via sysfs and systemd-tmpfiles.

How about we at least leave a warning like "You need kernel patchsets from upstream to enable all features." in package/module description.
