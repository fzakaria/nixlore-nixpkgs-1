From: "dajamox" <dajamox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vendor-reset - fails building for newer kernels
Date: Fri, 15 Nov 2024 16:00:03 +0000
Message-ID: <344679.c2479303825@nixpkgs.nixlore.dev>
In-Reply-To: <344679@nixpkgs.nixlore.dev>
References: <344679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344679#issuecomment-2479303825
X-GitHub-Login: dajamox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine now when added to boot.extraModulePackages and loads with kernelModules.
