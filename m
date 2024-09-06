From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: define the differences in `valgrind` and `valgrind-light` on search.nixos.org
Date: Fri, 06 Sep 2024 14:51:41 +0000
Message-ID: <340107.c2334235114@nixpkgs.nixlore.dev>
In-Reply-To: <340107@nixpkgs.nixlore.dev>
References: <340107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340107#issuecomment-2334235114
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> \<... link ...>

ohww, didn't know there's one more thing modifying the package description.
```nix
  valgrind-light = res.valgrind.override { gdb = null; };
```
[lldb-mi-repo]: https://github.com/lldb-tools/lldb-mi "lldb-mi"
[nix-pkgs]: https://search.nixos.org/packages?show=lldb-mi "search.nixos.org/packages"
[kdePackages.kdevelop]: https://search.nixos.org/packages?show=kdePackages.kdevelop&query=kdevelop "kdePackages.kdevelop"

> the only difference is no `gdb` hardcoding as a dependency (`gdb` is usually not needed for non-interactive use like tests)

so, would that be useful to someone who's not using `gdb` otherwise?
as i might have been that "someone", had the `[lldb-mi][lldb-mi-repo]` (for use with `[kdePackages.kdevelop]`) been available in [nix-pkgs] :smiley: :laughing:
