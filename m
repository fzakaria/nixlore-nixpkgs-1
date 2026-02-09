From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/generic/setup.sh: extract Make logic
Date: Mon, 09 Feb 2026 19:08:53 +0000
Message-ID: <298838.c3873399755@nixpkgs.nixlore.dev>
In-Reply-To: <298838@nixpkgs.nixlore.dev>
References: <298838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298838#issuecomment-3873399755
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally plan to call the default phases `scriptConfigurePhase`, `makeBuildPhase`, `makeInstallPhase`, etc., just as the existing `cmakeConfigurePhase`, which means "configured with CMake".

`scriptConfigure` means "configure with script" and `makeInstall` means "install with make" (not "make the install process").

It does sound a bit awkward, but I'm running out of ideas.
