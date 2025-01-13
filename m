From: "ckgxrg-salt" <ckgxrg-salt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF `passthru.firmware`: MMIO emulation failed
Date: Mon, 13 Jan 2025 14:15:39 +0000
Message-ID: <373416.c2587220891@nixpkgs.nixlore.dev>
In-Reply-To: <373416@nixpkgs.nixlore.dev>
References: <373416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373416#issuecomment-2587220891
X-GitHub-Login: ckgxrg-salt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm thinking there are two separate bugs here:
> 
> 1. We should not be using `OVMF_CODE.fd`, but the merged `OVMF.fd`
> 2. Something is preventing NixOS from booting on EFI on Xen.
>    2b. **OR** OVMF on Xen is broken entirely.
> 
> For now, I think the actionable issue is to fix `#1`. `#2` needs more investigation.

Tested an arch installation iso, the problem is the same
Guess it's unlikely just NixOS iso's fault
