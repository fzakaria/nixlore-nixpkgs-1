From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: add OpenCL support
Date: Sat, 29 Jun 2024 17:58:20 +0000
Message-ID: <280482.c2198277234@nixpkgs.nixlore.dev>
In-Reply-To: <280482@nixpkgs.nixlore.dev>
References: <280482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280482#issuecomment-2198277234
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this with 
```bash
nix run github:nixos/nixpkgs/refs/pull/280482/merge#john -- --list=opencl-devices
```
Seems to work fine.
