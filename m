From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprintd: 1.94.6 -> 1.94.8
Date: Tue, 29 Oct 2024 07:37:31 +0000
Message-ID: <344384.c2443463312@nixpkgs.nixlore.dev>
In-Reply-To: <344384@nixpkgs.nixlore.dev>
References: <344384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344384#issuecomment-2443463312
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with:
```
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency pam_wrapper found: NO (tried pkgconfig)

meson.build:132:18: ERROR: Dependency "pam_wrapper" not found, tried pkgconfig
```
