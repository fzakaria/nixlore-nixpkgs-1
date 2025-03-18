From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] clairvoyant: 3.1.8 -> 3.1.10
Date: Tue, 18 Mar 2025 18:38:48 +0000
Message-ID: <386726.c2734355918@nixpkgs.nixlore.dev>
In-Reply-To: <386726@nixpkgs.nixlore.dev>
References: <386726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386726#issuecomment-2734355918
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails:

```
Dependency libadwaita-1 found: NO. Found 1.6.2 but need: '>=1.6.4'
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency libadwaita-1 found: NO 
meson.build:68:4: ERROR: Dependency lookup for libadwaita-1 with method 'pkgconfig' failed: Invalid version, need 'libadwaita-1' ['>=1.6.4'] found '1.6.2'.
A full log can be found at /build/source/build/meson-logs/meson-log.txt
```
