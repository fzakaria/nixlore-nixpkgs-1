From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Tue, 30 Jan 2024 16:57:21 +0000
Message-ID: <268378.c1917485923@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-1917485923
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nonetrix I believe comfyui is using the intel extension for pytorch for the intel arc implementation. I tried to make that work on Nixos in the past but it required some libraries not currently packaged in nixos e.g. dpcpp for sycl. I've tried to package that (dpcpp) but its pretty hard to package a llvm compiler.. at least for me. Maybe one can also reuse some existing binary packages from python or intel but nevertheless this is probably? out of scope for this PR
