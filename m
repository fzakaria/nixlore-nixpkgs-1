From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: put the linker for the target platform first
Date: Thu, 22 May 2025 08:59:30 +0000
Message-ID: <408710.c2900441759@nixpkgs.nixlore.dev>
In-Reply-To: <408710@nixpkgs.nixlore.dev>
References: <408710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408710#issuecomment-2900441759
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adjusted this to not use `false` and confirmed that `pkgsStatic.buildPackages.rustc` still works on Darwin and `pkgsCross.gnu64.rustc` is now fixed on `aarch64-linux`. I think it’s just a matter of deciding which we prefer between this and https://github.com/NixOS/nixpkgs/pull/407790 (which no longer depends on `pkgsStatic`).
