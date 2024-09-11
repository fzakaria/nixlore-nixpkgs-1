From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Wed, 11 Sep 2024 08:16:17 +0000
Message-ID: <341087.c2342966245@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2342966245
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, I tested `pkgsCross` and it's not that bad imo, `pkgsi686Linux` and `aarch64-multiplatform` are available in binary caches (assuming you're on x86_64 linux), I think riscv64 is available too? I'm not sure rn. `loongarch64` toolchain definitely will have to be built from src but it's not that bad, at least on 5600x + pretty sure it's a common thing in Nix teams to have a shared binary cache filled by CI/CD.
