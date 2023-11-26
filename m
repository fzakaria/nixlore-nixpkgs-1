From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-launcher: init at unstable-2023-12-13
Date: Sun, 26 Nov 2023 00:04:13 +0000
Message-ID: <266716.c1826446841@nixpkgs.nixlore.dev>
In-Reply-To: <266716@nixpkgs.nixlore.dev>
References: <266716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266716#issuecomment-1826446841
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this package has some unusual stuff in it, like `RUSTFLAGS`, we should check it's using the right variables for cross-compilation:
> 
> @ofborg test pkgsCross.riscv64.cosmic-launcher

Is this good to merge now?
