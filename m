From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.dbus-python: 1.2.18 -> 1.3.2
Date: Thu, 15 Feb 2024 14:53:24 +0000
Message-ID: <272150.c1946257070@nixpkgs.nixlore.dev>
In-Reply-To: <272150@nixpkgs.nixlore.dev>
References: <272150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272150#issuecomment-1946257070
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @mweinelt ! Is there any chance you could get back to this? 

---

I have no idea what I'm doing, but I was able to find some info regarding your first question:
https://mesonbuild.com/Pkgconfig-module.html

> `install_dir` the directory to install to, defaults to the value of option `libdir` followed by `/pkgconfig`

Also, I found this: https://github.com/mesonbuild/meson-python/issues/240. It looks like `meson-python` can't install the `pc` file outside of `site-packages` if I'm reading it correctly 🤔 

I searched `nixpkgs` and found some derivations that patch `meson.build` files with a different `install_dir`, but none do that for `pc` files.
