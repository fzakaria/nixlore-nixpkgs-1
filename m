From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: interim fix for open driver's nvidia-uvm softdep
Date: Tue, 13 Aug 2024 18:03:21 +0000
Message-ID: <334340.c2286824730@nixpkgs.nixlore.dev>
In-Reply-To: <334340@nixpkgs.nixlore.dev>
References: <334340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334340#issuecomment-2286824730
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Wait, now I'm re-reading the comment left at `softdep`... 

https://github.com/NixOS/nixpkgs/blob/19674872444bb3e0768249e724d99c8649c3bd78/nixos/modules/hardware/video/nvidia.nix#L286-L303

@eljamm can you confirm the `kernelModules` approach works for you correctly after a full reboot&c?
