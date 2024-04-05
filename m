From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle is broken after glibc update (under steam-run)
Date: Fri, 05 Apr 2024 17:23:11 +0000
Message-ID: <301798.c2040297126@nixpkgs.nixlore.dev>
In-Reply-To: <301798@nixpkgs.nixlore.dev>
References: <301798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301798#issuecomment-2040297126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/vrkmyfvmlra5qyyfsjx1vvr9rnsg964l-openjdk-21+35/lib/openjdk/bin/java: symbol lookup error: /lib64/libc.so.6: undefined symbol: __tunable_is_initialized, version GLIBC_PRIVATE

This is probably caused by a glibc update, maybe https://github.com/NixOS/nixpkgs/commit/ddc361cfcae587fa40446df4f5a72f50574d06da
