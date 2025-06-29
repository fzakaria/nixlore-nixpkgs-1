From: "Nanamiiiii" <Nanamiiiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kernel: cannot control the modules load order
Date: Sun, 29 Jun 2025 05:03:36 +0000
Message-ID: <420419.c3016313205@nixpkgs.nixlore.dev>
In-Reply-To: <420419@nixpkgs.nixlore.dev>
References: <420419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420419#issuecomment-3016313205
X-GitHub-Login: Nanamiiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Janrupf  Thanks so much. This works fine for me!
I changed my configuration to include all vfio modules into `initrd.availableKernelModules`.
Then, I set the dependency of the modules in `extraModprobeConfig`. This works as I expected in the initrd.
