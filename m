From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incus: add support for software TPMs
Date: Tue, 23 Apr 2024 14:50:48 +0000
Message-ID: <306239.c2072558186@nixpkgs.nixlore.dev>
In-Reply-To: <306239@nixpkgs.nixlore.dev>
References: <306239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306239#issuecomment-2072558186
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not exactly sure though that `virtualisation.tpm` is doing you any good because your guest has a TPM, but Incus uses swtpm (I suppose?) to create yet another vTPM for the VMs (VM in the VM) inside the VM test.

So, I think you can do without it, except if you want to link together host VM to deep guest VMs.
