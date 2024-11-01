From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-nvidia-gpu-exporter: initial version 1.2.1
Date: Fri, 01 Nov 2024 20:14:50 +0000
Message-ID: <308231.c2452526486@nixpkgs.nixlore.dev>
In-Reply-To: <308231@nixpkgs.nixlore.dev>
References: <308231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308231#issuecomment-2452526486
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvidia-smi has to be provided by the operating system, to stay compatible with the installed driver. Example:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/coolercontrol.nix#L54
