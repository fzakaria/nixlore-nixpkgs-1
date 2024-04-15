From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pybind11: 2.11.1 -> 2.12.0
Date: Mon, 15 Apr 2024 09:10:20 +0000
Message-ID: <299864.c2056325398@nixpkgs.nixlore.dev>
In-Reply-To: <299864@nixpkgs.nixlore.dev>
References: <299864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299864#issuecomment-2056325398
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the build of scipy now regressed on x86_64-darwin (but not the other three platforms):
   https://hydra.nixos.org/build/256212026#tabs-buildsteps
   https://hydra.nixos.org/build/256034246#tabs-buildsteps
   /cc the staging-next PR #303527
