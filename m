From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Mon, 15 Jan 2024 12:12:34 +0000
Message-ID: <278969.c1892053159@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1892053159
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder whether it would make sense to make CDI the default

I agree that we should move to CDI and make that the default.

We also have to take into account the use case of cross-compiling or building a NixOS system for a remote system, where we cannot use `nvidia-ctk cdi generate` on the build system in an automatic fashion, because the build system might be completely different from the host one -- it might not even have the GPU's that will be present on the host. --
