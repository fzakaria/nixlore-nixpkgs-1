From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox guest make `nixos-rebuild switch` very slow at `setting up tmpfiles` step.
Date: Fri, 05 Apr 2024 14:47:59 +0000
Message-ID: <301808.c2039992784@nixpkgs.nixlore.dev>
In-Reply-To: <301808@nixpkgs.nixlore.dev>
References: <301808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301808#issuecomment-2039992784
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The guest.enable and host.enable are somewhat mutually exclusive. You use the guest one in the guest and the host one on the host.
> 
> I guess you enabled the guest one by accident and that times out?

I'm very confused. You are 100% right!
Sorry for disturbing and thank you.
