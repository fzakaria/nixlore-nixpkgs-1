From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: softdep on nvidia-uvm fails with the open driver (breaks CUDA)
Date: Sat, 18 Oct 2025 05:06:23 +0000
Message-ID: <334180.c3417813870@nixpkgs.nixlore.dev>
In-Reply-To: <334180@nixpkgs.nixlore.dev>
References: <334180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334180#issuecomment-3417813870
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately despite the merged workarounds, I am seeing nvidia_uvm not get loaded despite being in `boot.kernelModules`. I ended up writing a hacky oneshot systemd unit to modprobe it 😕
