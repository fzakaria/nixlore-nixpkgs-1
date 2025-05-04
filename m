From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.constantdict: init at 2025.1.1; python312Packages.codepy: 2019.1 -> 2025.1; python312Packages.loopy: 2024.1 -> 2025.1
Date: Sun, 04 May 2025 16:05:18 +0000
Message-ID: <403091.c2849292613@nixpkgs.nixlore.dev>
In-Reply-To: <403091@nixpkgs.nixlore.dev>
References: <403091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403091#issuecomment-2849292613
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to follow the debian recipe 
https://sources.debian.org/src/pocl/6.0-6/debian/rules/#L60
by setting -DLLC_HOST_CPU=GENERIC -DKERNELLIB_HOST_CPU_VARIANTS=distro

But the cmake raise error "Cannot build with CPU autodetection distro variants build, and enforce LLC_HOST_CPU at the same time.  Please pick one"

Some change are made in CMakeList.txt since version 6.0-unstable-2025-01-02.
