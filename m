From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: whipper execution fails with ImportError
Date: Sun, 26 May 2024 12:32:49 +0000
Message-ID: <312306.c2132204574@nixpkgs.nixlore.dev>
In-Reply-To: <312306@nixpkgs.nixlore.dev>
References: <312306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312306#issuecomment-2132204574
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Note**: Adding `wrapGAppsHook` to `nativeBuildInputs` double-wraps all executables, but allows `whipper` to run successfully.
