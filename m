From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: add vtk-dicom module
Date: Tue, 01 Jul 2025 06:11:29 +0000
Message-ID: <317335.c3021979412@nixpkgs.nixlore.dev>
In-Reply-To: <317335@nixpkgs.nixlore.dev>
References: <317335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317335#issuecomment-3021979412
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems darwin build is broken
```
vtk-aarch64-darwin> /tmp/nix-build-vtk-9.2.6.drv-0/VTK-9.2.6/Remote/vtkDICOM/Source/vtkDICOMDirectory.cxx:35:10: fatal error: 'sqlite3.h' file not found
vtk-aarch64-darwin>    35 | #include <sqlite3.h>
vtk-aarch64-darwin>       |          ^~~~~~~~~~~
vtk-aarch64-darwin> 1 error generated.
```
