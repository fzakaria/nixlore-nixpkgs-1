From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remmina: fix Python 3 not available on `PATH`
Date: Sat, 24 May 2025 11:43:26 +0000
Message-ID: <410017.c2906788946@nixpkgs.nixlore.dev>
In-Reply-To: <410017@nixpkgs.nixlore.dev>
References: <410017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410017#issuecomment-2906788946
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added CMake flags to set `PYTHON_INCLUDE_DIR` and `PYTHON_LIBRARY` as CMake was picking up system installed Python on macOS GitHub Actions runners even though I built with `sandbox = true`

see: https://cmake.org/cmake/help/latest/module/FindPythonLibs.html
