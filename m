From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook: set cargo target linker via env
Date: Wed, 26 Mar 2025 17:06:50 +0000
Message-ID: <389204.c2755132099@nixpkgs.nixlore.dev>
In-Reply-To: <389204@nixpkgs.nixlore.dev>
References: <389204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389204#issuecomment-2755132099
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I correct in my understanding that this new env variable will have higher priority than the value in `.cargo/config.toml`, effectively ignoring that file for the purpose of linking?
Currently I'm explicitly setting linker flags in there to work around wrong flags being passed for some exotic cross-compilation: https://github.com/NixOS/nixpkgs/issues/281527#issuecomment-2484562824 and following comment. Will I still be able to work around this? Ideally nixpkgs should set the correct linker anyway, but the issue has been pretty dead.
