From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencamlib: init at 2023.01.11, and use in freecad
Date: Sat, 19 Apr 2025 21:26:24 +0000
Message-ID: <400063.c2816872348@nixpkgs.nixlore.dev>
In-Reply-To: <400063@nixpkgs.nixlore.dev>
References: <400063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400063#issuecomment-2816872348
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package freecad has some unused buildInputs
```
nix-check-deps .#freecad-qt6        
/nix/store/j0q8199pgaj42rlpm71pk5kgs0lxj87g-freecad-1.0.0.drv has unused dependency: /nix/store/0zlh3zr46pd850c8bm9f8jgin25sxs8r-swig-4.3.0.drv
/nix/store/j0q8199pgaj42rlpm71pk5kgs0lxj87g-freecad-1.0.0.drv has unused dependency: /nix/store/ydz5x7iiqvc9dy08hn1a7kld3350rcf3-libXmu-1.2.1.drv
/nix/store/j0q8199pgaj42rlpm71pk5kgs0lxj87g-freecad-1.0.0.drv has unused dependency: /nix/store/ps1lxw1lj5icdx8305sv7knrsl6wssv2-libf2c-20160102.drv
/nix/store/j0q8199pgaj42rlpm71pk5kgs0lxj87g-freecad-1.0.0.drv has unused dependency: /nix/store/3gc318i9mlb5c595gvsxzi7fddwi4yi5-doxygen-1.13.2.drv
```
but it does use opencamlib
