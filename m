From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Tue, 17 Dec 2024 21:10:16 +0000
Message-ID: <302959.c2549637596@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#issuecomment-2549637596
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also added a new NixOS module to configure the EtherCAT kernel module in b51ca578ae500cbcabd7af2df97ce2deb9ef00d8, as well as a NixOS VM test alongside it in 7e95ba9df377bfe5f5463a325e201c53af067609 which verifies that the kernel module can be loaded and the userspace tooling detects a dummy EtherCAT master interface.
