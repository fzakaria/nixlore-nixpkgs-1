From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sendme: fix `checkPhase` with `sandbox=relaxed` on Darwin
Date: Sat, 10 May 2025 17:34:12 +0000
Message-ID: <386891.c2869044591@nixpkgs.nixlore.dev>
In-Reply-To: <386891@nixpkgs.nixlore.dev>
References: <386891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386891#issuecomment-2869044591
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF?  It actually seems to work on Hydra:
https://hydra.nixos.org/job/nixpkgs/trunk/sendme.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/sendme.x86_64-darwin
