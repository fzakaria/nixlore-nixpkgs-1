From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencamlib: init at 2023.01.11, and use in freecad
Date: Sat, 19 Apr 2025 21:18:20 +0000
Message-ID: <400063.c2816869860@nixpkgs.nixlore.dev>
In-Reply-To: <400063@nixpkgs.nixlore.dev>
References: <400063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400063#issuecomment-2816869860
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks.
> 
> `freecad-qt6` builds and tests fine for me on `x86_64-linux` though -- do you have any logs available? particularly for darwin (which i can't test) and aarch64 (which will take a while to build).

I can build freecad-qt6 with this commit on my x86_64-linux computer too. We can safely ignore the failure report on linux platform.
building opencamlib on darwin platform require extra buildInputs llvmPackages.openmp
