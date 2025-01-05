From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypy derivations produce broken python installation for x86_64-linux
Date: Sun, 05 Jan 2025 20:11:25 +0000
Message-ID: <280855.c2571738241@nixpkgs.nixlore.dev>
In-Reply-To: <280855@nixpkgs.nixlore.dev>
References: <280855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280855#issuecomment-2571738241
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #370527 (upgrading to 7.3.17) this seems to be fixed.

```
> pypy3 -m sysconfig
Platform: "linux-x86_64"
Python version: "3.10"
Current installation scheme: "posix_prefix"

Paths: 
	data = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c"
	include = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c/include/pypy3.10"
	platinclude = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c/include/pypy3.10"
	platlib = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c/lib/pypy3.10/site-packages"
	platstdlib = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c/lib/pypy3.10"
	purelib = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c/lib/pypy3.10/site-packages"
	scripts = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c/bin"
	stdlib = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c/lib/pypy3.10"

Variables: 
	ABIFLAGS = ""
	AR = "ar"
	ARFLAGS = "rc"
	CC = "gcc -pthread"
	CCSHARED = "-fPIC"
	CFLAGS = "-DNDEBUG -O2"
	CONFINCLUDEPY = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c/include/pypy3.10"
	CXX = "g++ -pthread"
	EXE = ""
	EXT_SUFFIX = ".pypy310-pp73-x86_64-linux-gnu.so"
	GNULD = "yes"
	INCLUDEPY = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c/include/pypy3.10"
	LDCXXSHARED = "c++ -shared -Wl,-O1 -Wl,-Bsymbolic-functions"
	LDFLAGS = "-Wl,-Bsymbolic-functions"
	LDLIBRARY = "libpypy3.9-c.so"
	LDSHARED = "gcc -pthread -shared -Wl,-Bsymbolic-functions"
	LDVERSION = "3.10"
	LIBDIR = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c/bin"
	LIBRARY = ""
	MULTIARCH = "x86_64-linux-gnu"
	OPT = "-DNDEBUG -O2"
	Py_DEBUG = "0"
	Py_ENABLE_SHARED = "0"
	SHLIB_SUFFIX = ".so"
	SIZEOF_VOID_P = "8"
	SO = ".pypy310-pp73-x86_64-linux-gnu.so"
	SOABI = "pypy310-pp73"
	TZPATH = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c/share/zoneinfo:/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c/lib/zoneinfo:/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c/share/lib/zoneinfo:/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c/../etc/zoneinfo:/usr/share/zoneinfo:/usr/lib/zoneinfo:/usr/share/lib/zoneinfo:/etc/zoneinfo"
	VERSION = "3.10"
	abiflags = ""
	base = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c"
	exec_prefix = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c"
	implementation = "PyPy"
	implementation_lower = "pypy"
	installed_base = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c"
	installed_platbase = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c"
	platbase = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c"
	platlibdir = "lib"
	prefix = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c"
	projectbase = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c"
	py_version = "3.10.14"
	py_version_nodot = "310"
	py_version_nodot_plat = ""
	py_version_short = "3.10"
	srcdir = "/nix/store/l9dp1qfg2nbzkjk3w2yj40hjf4wy7bq5-pypy3.10-7.3.17/pypy3.10-c"
```
