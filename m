From: "bornav" <bornav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Sun, 10 Aug 2025 10:04:38 +0000
Message-ID: <288037.c3172518819@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3172518819
X-GitHub-Login: bornav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kbrowder recent change made approximatly in may made the container toolkit not available /run/, my comment above still stands, just the BinaryName needs changing, the one you specified works
the new working [nvidia.nix](https://github.com/bornav/fluxcd/blob/b0b9bcdbe9163c2d2f25fa19eb0406735b2ed85d/nix/kube/rke2-local-node-01/nvidia.nix) file for rke2

i still dont understand why they tell us to no longer use
`virtualisation.docker.enableNvidia` but   `hardware.nvidia-container-toolkit.enable` when with only the container toolkit it still does not work...
