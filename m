From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cryptsetup
Date: Tue, 15 Apr 2025 03:26:36 +0000
Message-ID: <384015.c2803673759@nixpkgs.nixlore.dev>
In-Reply-To: <384015@nixpkgs.nixlore.dev>
References: <384015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384015#issuecomment-2803673759
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does fail. The chain is `pkgsLLVM.gcr` -> `wrap-gapps-hooks` -> `gtk+3-3.24.49` -> `at-spi2-core-2.54.1` -> `systemd-257.3` -> `cryptsetup-2.7.5`.
