From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 1.0.7 -> 1.3.0, gcc15: backport aarch64 ICE on vreg split
Date: Tue, 11 Nov 2025 16:39:20 +0000
Message-ID: <320616.c3517798404@nixpkgs.nixlore.dev>
In-Reply-To: <320616@nixpkgs.nixlore.dev>
References: <320616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320616#issuecomment-3517798404
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's safe to assume the workaround for the GCC bug might be fine, unless we want to switch this to GCC 15 if that indeed does fix this.

gdal: builds
libjxl: builds
ssimulacra2: fails with version error, builds after adding `pkg-config` to `nativeBuildInputs`
vips: builds
