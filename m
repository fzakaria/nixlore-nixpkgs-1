From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prusa-slicer: 2.8.0 -> 2.9.0
Date: Mon, 23 Dec 2024 17:24:53 +0000
Message-ID: <367376.c2560063997@nixpkgs.nixlore.dev>
In-Reply-To: <367376@nixpkgs.nixlore.dev>
References: <367376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367376#issuecomment-2560063997
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting a breakage in the super-slicer-beta package, which I've not yet debugged further, or even checked if it exists prior to this change...

```
CMake Error at src/occt_wrapper/CMakeLists.txt:22 (find_package):
  Could not find a configuration file for package "OpenCASCADE" that is
  compatible with requested version "7.6.2".

  The following configuration files were considered but not accepted:

    /nix/store/yqk4xxvw5pmjjq3ah4dahka5i8yxw0z6-opencascade-occt-7.6.1/lib/cmake/opencascade/OpenCASCADEConfig.cmake, version: 7.6.1



-- Configuring incomplete, errors occurred!
```
