From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edk2: fix hash
Date: Sun, 07 Jul 2024 14:20:32 +0000
Message-ID: <325267.c2212467111@nixpkgs.nixlore.dev>
In-Reply-To: <325267@nixpkgs.nixlore.dev>
References: <325267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325267#issuecomment-2212467111
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 325267` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- quickemu
- quickgui

  10 packages built:

- OVMF
- OVMF-cloud-hypervisor
- OVMF-cloud-hypervisor.fd
- OVMF.fd
- OVMFFull
- OVMFFull.fd
- edk2
- edk2-uefi-shell
- lxd-lts
- multipass

`ceph` being broken breaks `quickemu`, `quickgui`. I have proposed the `ceph` fix already at #325059

![image](https://github.com/NixOS/nixpkgs/assets/5861043/641e02e1-2532-4d0d-8517-10d75282dc34)

![image](https://github.com/NixOS/nixpkgs/assets/5861043/3d9cb4b5-efea-4a33-ac40-766695901159)
