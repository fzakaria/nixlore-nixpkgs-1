From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.Rhisat2: fix build
Date: Wed, 10 Apr 2024 22:42:07 +0000
Message-ID: <302192.c2048553552@nixpkgs.nixlore.dev>
In-Reply-To: <302192@nixpkgs.nixlore.dev>
References: <302192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302192#issuecomment-2048553552
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense, `-m64` and `-msse2` are x86 specific. Upstream now support aarch64, you could backport the patch: https://github.com/fmicompbio/Rhisat2/commit/a0f27b018831b39f080f99e6db8a4b876fd56fc3
