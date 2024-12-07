From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.qt5.qtsvg
Date: Sat, 07 Dec 2024 19:54:58 +0000
Message-ID: <269756.c2525293285@nixpkgs.nixlore.dev>
In-Reply-To: <269756@nixpkgs.nixlore.dev>
References: <269756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269756#issuecomment-2525293285
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.aarch64-multiplatform.qt6.qtsvg` is also broken. The chain goes down to `qttranslations` (same as here) and if I disable that manually, `psqlodbc` also fails, and doesn't let `qtbase` compile.
