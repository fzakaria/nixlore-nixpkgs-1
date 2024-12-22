From: "CUB3D" <CUB3D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.qemu-user segfaults on startup on arm64
Date: Sun, 22 Dec 2024 17:39:40 +0000
Message-ID: <366902.c2558532545@nixpkgs.nixlore.dev>
In-Reply-To: <366902@nixpkgs.nixlore.dev>
References: <366902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366902#issuecomment-2558532545
X-GitHub-Login: CUB3D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it's never worked on arm64, the problem happens on the (first building) commit that added static qemu-user 6e81b41ce72f9e3a9190526977f1dafa5c969512
