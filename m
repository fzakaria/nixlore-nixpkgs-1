From: "Hayajiro" <Hayajiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondsel: init at 2024.1.0
Date: Sun, 25 Feb 2024 14:41:28 +0000
Message-ID: <284996.c1962961798@nixpkgs.nixlore.dev>
In-Reply-To: <284996@nixpkgs.nixlore.dev>
References: <284996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284996#issuecomment-1962961798
X-GitHub-Login: Hayajiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running nixos-unstable on `x86_64-linux` , the package doesn't seem to work for me. Trying to launch ondsel with varying errors, most of the time the following:
```
❯ ondsel
Ondsel 2024.1.0, Libs: 2024.1.0R35694 (Git)
© FreeCAD team and Ondsel Inc., 2001-2024
Ondsel ES is based on the FreeCAD project and released under the terms of the LGPL2.1+ License.
Ondsel ES wouldn't be possible without the FreeCAD community.
      ###          #           #    ##### #####
     #   #         #           #    #     #
     #   # ###   ### #### #### #    #     #
     #   # #  # #  # #    #    #    ####  #####
     #   # #  # #  # #### ###  #    #         #
     #   # #  # #  #    # #    #    #         #
      ###  #  # #### #### #### ##   ##### #####

free(): invalid pointer
/nix/store/idbjbb813r5i0wyfr2vsrd2ak8zvy51f-ondsel-2024.1.0-extracted/AppRun: line 43: 103384 Aborted                 (core dumped) "${MAIN}" "$@"
```

Happens on multiple systems (combinations of AMD / Intel CPUs and AMD / NVidia GPUs), as well as both using Wayland and X11.

Will look into the details later, but seems like some additional work is required here.
