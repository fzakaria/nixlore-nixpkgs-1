From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exhibit: 1.2.0 -> 1.4.1
Date: Tue, 31 Dec 2024 14:29:10 +0000
Message-ID: <369684.r2526512846@nixpkgs.nixlore.dev>
In-Reply-To: <369684@nixpkgs.nixlore.dev>
References: <369684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369684#pullrequestreview-2526512846
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

got this build error on x86_64-linux:

```sh
error: builder for '/nix/store/0dff57hx7lsylzw52psnln83b803d6pi-exhibit-1.4.1.drv' failed with exit code 1;
       last 25 log lines:
       > Source dir: /build/source
       > Build dir: /build/source/build
       > Build type: native build
       > Project name: exhibit
       > Project version: 1.4.1
       > Host machine cpu family: x86_64
       > Host machine cpu: x86_64
       > Found pkg-config: YES (/nix/store/0d4m43yp69lrm8imxbqgl9zxjwwz52jw-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
       > Build-time dependency gio-2.0 found: YES 2.82.1
       > Program /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/bin/glib-compile-resources found: YES (/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/bin/glib-compile-resources)
       > Program msgfmt found: YES (/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgfmt)
       > Program desktop-file-validate found: YES (/nix/store/1a68w7414qcrvh3dkmyk434jckrzg41s-desktop-file-utils-0.28/bin/desktop-file-validate)
       > Program appstreamcli found: NO
       > Program glib-compile-schemas found: YES (/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/bin/glib-compile-schemas)
       > Program python3 found: YES (/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/bin/python3)
       > Configuring exhibit using configuration
       > Program msginit found: YES (/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msginit)
       > Program msgmerge found: YES (/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/msgmerge)
       > Program xgettext found: YES (/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5/bin/xgettext)
       > Could not find file LINGUAS in /build/source/help
       > Program itstool found: NO
       >
       > help/meson.build:1:6: ERROR: Program 'itstool' not found or not executable
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/0dff57hx7lsylzw52psnln83b803d6pi-exhibit-1.4.1.drv'.
error: 1 dependencies of derivation '/nix/store/4diz0g8kw7vkac646y4pzgq8bk3b7z4k-review-shell.drv' failed to build
```
