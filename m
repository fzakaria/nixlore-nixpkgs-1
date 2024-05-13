From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xmldiff: refactor
Date: Mon, 13 May 2024 22:14:00 +0000
Message-ID: <310097.c2108893275@nixpkgs.nixlore.dev>
In-Reply-To: <310097@nixpkgs.nixlore.dev>
References: <310097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310097#issuecomment-2108893275
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 310097` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- fira-math
- python311Packages.fontmake
- python311Packages.fontmake.dist
- python312Packages.fontmake
- python312Packages.fontmake.dist

  84 packages built:

- atomic-operator
- atomic-operator.dist
- checkov
- checkov.dist
- crackmapexec
- crackmapexec.dist
- cyclonedx-python
- cyclonedx-python.dist
- fontbakery (python311Packages.fontbakery)
- fontbakery.dist (python311Packages.fontbakery.dist)
- knowsmore
- knowsmore.dist
- netexec
- netexec.dist
- pip-audit
- pip-audit.dist
- python311Packages.babelfont
- python311Packages.babelfont.dist
- python311Packages.collidoscope
- python311Packages.collidoscope.dist
- python311Packages.cyclonedx-python-lib
- python311Packages.cyclonedx-python-lib.dist
- python311Packages.fontfeatures
- python311Packages.fontfeatures.dist
- python311Packages.glyphsets
- python311Packages.glyphsets.dist
- python311Packages.glyphslib
- python311Packages.glyphslib.dist
- python311Packages.glyphtools
- python311Packages.glyphtools.dist
- python311Packages.psrpcore
- python311Packages.psrpcore.dist
- python311Packages.py-serializable
- python311Packages.py-serializable.dist
- python311Packages.pypsrp
- python311Packages.pypsrp.dist
- python311Packages.skytemple-dtef
- python311Packages.skytemple-dtef.dist
- python311Packages.skytemple-files
- python311Packages.skytemple-files.dist
- python311Packages.skytemple-ssb-debugger
- python311Packages.skytemple-ssb-debugger.dist
- python311Packages.sphinxcontrib-wavedrom
- python311Packages.sphinxcontrib-wavedrom.dist
- python311Packages.wavedrom
- python311Packages.wavedrom.dist
- python311Packages.xmldiff
- python311Packages.xmldiff.dist
- python312Packages.babelfont
- python312Packages.babelfont.dist
- python312Packages.collidoscope
- python312Packages.collidoscope.dist
- python312Packages.cyclonedx-python-lib
- python312Packages.cyclonedx-python-lib.dist
- python312Packages.fontbakery
- python312Packages.fontbakery.dist
- python312Packages.fontfeatures
- python312Packages.fontfeatures.dist
- python312Packages.glyphsets
- python312Packages.glyphsets.dist
- python312Packages.glyphslib
- python312Packages.glyphslib.dist
- python312Packages.glyphtools
- python312Packages.glyphtools.dist
- python312Packages.psrpcore
- python312Packages.psrpcore.dist
- python312Packages.py-serializable
- python312Packages.py-serializable.dist
- python312Packages.pypsrp
- python312Packages.pypsrp.dist
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- python312Packages.sphinxcontrib-wavedrom
- python312Packages.sphinxcontrib-wavedrom.dist
- python312Packages.wavedrom
- python312Packages.wavedrom.dist
- python312Packages.xmldiff
- python312Packages.xmldiff.dist
- skytemple
- skytemple.dist

there is a bug with the `python3Packages` alias on ofborg, i'd like to check the other platforms

@ofborg build python311Packages.xmldiff python312Packages.xmldiff
