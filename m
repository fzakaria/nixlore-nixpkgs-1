From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 23.21 -> LTS 23.24
Date: Mon, 16 Jun 2025 22:11:23 +0000
Message-ID: <413046.c2978314062@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046#issuecomment-2978314062
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

w.r.t. gi-soup2

73b1018231d94b9a34871c622b6af2fde6dfafc0 is the first bad commit
```
commit 73b1018231d94b9a34871c622b6af2fde6dfafc0
Author: Jan Tojnar <jtojnar@gmail.com>
Date:   Mon Mar 3 00:02:15 2025 +0000

    gobject-introspection: 1.82.0 → 1.83.2
    
    https://gitlab.gnome.org/GNOME/gobject-introspection/-/compare/1.82.0...1.83.2
    
    Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>

 ...-scanner-Prefer-some-getters-over-others.patch | 92 +++++++++++++++++++++
 .../libraries/gobject-introspection/default.nix   | 14 ++--
 2 files changed, 97 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/libraries/gobject-introspection/0001-scanner-Prefer-some-getters-over-others.patch
```
