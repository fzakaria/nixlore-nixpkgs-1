From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxManualConfig: forbid config errors on aarch64
Date: Sat, 18 Jan 2025 17:10:19 +0000
Message-ID: <366004.c2599792994@nixpkgs.nixlore.dev>
In-Reply-To: <366004@nixpkgs.nixlore.dev>
References: <366004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366004#issuecomment-2599792994
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.4 doesn't seem to pass and a few others:
https://hydra.nixos.org/eval/1811099?filter=linuxKernel.kernels.linux_&compare=1811081#tabs-now-fail

/cc the staging-next PR https://github.com/NixOS/nixpkgs/pull/371501
