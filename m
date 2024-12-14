From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos 24.11 hardware.nvidia.prime.amdgpuBusId's type only allows pci bus id's that would be decimal not hexadecimal
Date: Sat, 14 Dec 2024 22:10:20 +0000
Message-ID: <365241.c2543359178@nixpkgs.nixlore.dev>
In-Reply-To: <365241@nixpkgs.nixlore.dev>
References: <365241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365241#issuecomment-2543359178
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try 107 instead of 6b
> Before putting them into your configuration, however, they must first be reformatted — take the last three numbers, convert them from hexadecimal to decimal, remove the leading zeroes, concatenate them with colons, and then add a PCI: prefix. Then, they can be set under intelBusId, nvidiaBusId, or amdgpuBusId in hardware.nvidia.prime, depending on the manufacturer of the GPU:

https://wiki.nixos.org/wiki/NVIDIA
