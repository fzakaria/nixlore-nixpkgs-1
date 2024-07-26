From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages: get rid of uses of nose
Date: Fri, 26 Jul 2024 21:43:45 +0000
Message-ID: <326513.c2253548659@nixpkgs.nixlore.dev>
In-Reply-To: <326513@nixpkgs.nixlore.dev>
References: <326513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326513#issuecomment-2253548659
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using https://github.com/trofi/nixpkgs-overlays/blob/main/lib/arevdeps.nix I got this list:

$ nix-instantiate --impure --read-write-mode --eval --strict ~/.config/nixpkgs/lib/arevdeps.nix --argstr attrName python311Packages.nose -I nixpkgs=$PWD --arg verbose 2 --arg depth 2
```
python311Packages.actdiag
python311Packages.biopandas
python311Packages.blockdiag
python311Packages.boto
python311Packages.braintree
python311Packages.bx-python
python311Packages.cassandra-driver
python311Packages.cgroup-utils
python311Packages.changefinder
python311Packages.chart-studio
python311Packages.dm-control
python311Packages.dodgy
python311Packages.envs
python311Packages.flask-restful
python311Packages.hkdf
python311Packages.http-ece
python311Packages.jsonable
python311Packages.libgpuarray
python311Packages.locationsharinglib
python311Packages.lockfile
python311Packages.mohawk
python311Packages.mwtypes
python311Packages.mwxml
python311Packages.neo
python311Packages.nose
python311Packages.nose-pattern-exclude
python311Packages.nose-timer
python311Packages.nose-warnings-filters
python311Packages.nose-xunitmp
python311Packages.nwdiag
python311Packages.ofxhome
python311Packages.ofxtools
python311Packages.para
python311Packages.paramz
python311Packages.paver
python311Packages.pid
python311Packages.pprintpp
python311Packages.preggy
python311Packages.premailer
python311Packages.prison
python311Packages.prox-tv
python311Packages.ptable
python311Packages.pycdio
python311Packages.pycontracts
python311Packages.pydy
python311Packages.pyexcel-ods
python311Packages.pyexcel-xls
python311Packages.pygatt
python311Packages.pygeoip
python311Packages.pygogo
python311Packages.pygtfs
python311Packages.pylacrosse
python311Packages.pypass
python311Packages.pyquaternion
python311Packages.pyrfc3339
python311Packages.pysrt
python311Packages.python-etcd
python311Packages.python-hglib
python311Packages.python-mapnik
python311Packages.pytimeparse
python311Packages.pyutilib
python311Packages.rauth
python311Packages.safe
python311Packages.sampledata
python311Packages.scikit-fuzzy
python311Packages.selectors2
python311Packages.seqdiag
python311Packages.sphinx-rtd-dark-mode
python311Packages.sqlalchemy-mixins
python311Packages.sure
python311Packages.svgutils
python311Packages.telfhash
python311Packages.tempita
python311Packages.tissue
python311Packages.traittypes
python311Packages.unicode-slugify
python311Packages.vxi11
python311Packages.webhelpers
python311Packages.weboob
python311Packages.xlwt
```
