From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.aerosandbox: init at 4.2.5; python312Packages.neurafoil: init at 0.2.3
Date: Tue, 20 Aug 2024 01:50:00 +0000
Message-ID: <326696.c2297811159@nixpkgs.nixlore.dev>
In-Reply-To: <326696@nixpkgs.nixlore.dev>
References: <326696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326696#issuecomment-2297811159
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly the `tar` file from PyPI does not include the tests:
```
$ tree ~/Downloads/aerosandbox-4.2.6
├── aerosandbox
│   ├── aerodynamics
│   ├── atmosphere
│   ├── common.py
│   ├── dynamics
│   ├── geometry
│   ├── __init__.py
│   ├── library
│   ├── modeling
│   ├── numpy
│   ├── optimization
│   ├── performance
│   ├── propulsion
│   ├── README.md
│   ├── structures
│   ├── tools
│   ├── visualization
│   └── weights
├── AeroSandbox.egg-info
│   ├── dependency_links.txt
│   ├── PKG-INFO
│   ├── requires.txt
│   ├── SOURCES.txt
│   └── top_level.txt
├── LICENSE.txt
├── MANIFEST.in
├── PKG-INFO
├── README.md
├── setup.cfg
├── setup.py
└── studies
    ├── MultiBoomSparMass_v1
    └── MultiBoomSparMass_v2
```
