From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.dbus-python: 1.2.18 -> 1.3.2
Date: Tue, 16 Apr 2024 22:18:56 +0000
Message-ID: <272150.c2060007095@nixpkgs.nixlore.dev>
In-Reply-To: <272150@nixpkgs.nixlore.dev>
References: <272150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272150#issuecomment-2060007095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `install_dir` the directory to install to, defaults to the value of option `libdir` followed by `/pkgconfig`

install_dir is changed to fit into the wheel structure. When trying to override it with ``install_dir: get_option('libdir') / 'pkgconfig'`` it just fails with ``('\x1b[31m',)meson-python: error: Could not map installation path to an equivalent wheel directory: 'lib/pkgconfig/dbus-python.pc'``
