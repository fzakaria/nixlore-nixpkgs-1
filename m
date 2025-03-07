From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_code-cursor_0.45.11_=E2=86=92_0.46.8?=
Date: Fri, 07 Mar 2025 18:11:07 +0000
Message-ID: <386176.c2707092146@nixpkgs.nixlore.dev>
In-Reply-To: <386176@nixpkgs.nixlore.dev>
References: <386176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386176#issuecomment-2707092146
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't you add it temporarily or as a new package, appimage version?

I'm sorry to say that nixpkgs doesn't have "temporary" packages. Our current build downloads app images for Linux {x86 and arm64} and disk images (.dmg) for MacOS (also x86 and arm64).

I'm looking into using the api for downloads, but they're not supplying the same AppImage layout as we're currently using.
