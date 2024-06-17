From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyfftw: remove
Date: Mon, 17 Jun 2024 09:59:48 +0000
Message-ID: <320488.c2172940119@nixpkgs.nixlore.dev>
In-Reply-To: <320488@nixpkgs.nixlore.dev>
References: <320488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320488#issuecomment-2172940119
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just try `rm versioneer.py` in the `postPatch` and added `versioneer` to `build-system`, but this gives the following:

```
Error compiling Cython file:
------------------------------------------------------------
...
# the types supported in this build
_supported_types = []
_supported_nptypes_complex = []
_supported_nptypes_real = []

IF HAVE_SINGLE:
  ^
------------------------------------------------------------

pyfftw/pyfftw.pyx:73:3: Compile-time name 'HAVE_SINGLE' not defined
...
```

The log is much longer.
