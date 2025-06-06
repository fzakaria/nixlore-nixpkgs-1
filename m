From: "robert-elles" <robert-elles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.granian: don't force a custom allocator
Date: Fri, 06 Jun 2025 08:42:32 +0000
Message-ID: <414234.c2948526252@nixpkgs.nixlore.dev>
In-Reply-To: <414234@nixpkgs.nixlore.dev>
References: <414234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414234#issuecomment-2948526252
X-GitHub-Login: robert-elles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when trying to apply this patch on latest nixpks unstable i get:
```
       error: builder for '/nix/store/wayp2if4h5wm5g4ys5z20f3cn24xsdm2-nixpkgs-patched.drv' failed with exit code 1;
       last 11 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/1zw47fx5h4x65n914j4b9iz0j3v17aw0-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/5id8m1p7xls62zdk2wkwpy881zbim4q7-414234.patch
       > patching file pkgs/development/python-modules/granian/default.nix
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 4 out of 4 hunks ignored -- saving rejects to file pkgs/development/python-modules/granian/default.nix.rej
       > patching file pkgs/development/python-modules/granian/no-alloc.patch
```
