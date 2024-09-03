From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura: 0.5.6 -> 0.5.8, all plugins updated
Date: Tue, 03 Sep 2024 19:33:20 +0000
Message-ID: <337383.r2278309881@nixpkgs.nixlore.dev>
In-Reply-To: <337383@nixpkgs.nixlore.dev>
References: <337383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337383#pullrequestreview-2278309881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build

```
Dependency mupdf found: NO. Found 1.23.6 but need: '>=1.24'
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency mupdf found: NO (tried pkgconfig and cmake)
Has header "mupdf/fitz/version.h" : YES 
Has header "mupdf/fitz.h" : YES 
Has header "mupdf/pdf.h" : YES 
Library mupdf found: YES
meson.build:45:4: ERROR: Problem encountered: mupdf 1.24 or newer is required
A full log can be found at /build/zathura-pdf-mupdf-0.4.4/build/meson-logs/meson-log.txt
error: builder for '/nix/store/bvc3qjc4jrf7lndwlr0g00yw8wsscffv-zathura-pdf-mupdf-0.4.4.drv' failed with exit code 1;
```

Also it would be better to do each update in its own commit. Then ofborg would also build all packages.
