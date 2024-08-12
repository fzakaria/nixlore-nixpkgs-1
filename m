From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: softdep on nvidia-uvm fails with the open driver (breaks CUDA)
Date: Mon, 12 Aug 2024 17:14:48 +0000
Message-ID: <334180.c2284535323@nixpkgs.nixlore.dev>
In-Reply-To: <334180@nixpkgs.nixlore.dev>
References: <334180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334180#issuecomment-2284535323
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The EGL error seems unrelated. But also I don't quite understand how could `nvidia-uvm` it not be loaded when `nvidia` is (EDIT: and when manual `modprobe nvidia_uvm` helps)
