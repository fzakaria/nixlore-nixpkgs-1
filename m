From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui: 4.9.5 -> 4.9.6
Date: Wed, 23 Apr 2025 21:14:09 +0000
Message-ID: <400949.c2825516928@nixpkgs.nixlore.dev>
In-Reply-To: <400949@nixpkgs.nixlore.dev>
References: <400949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400949#issuecomment-2825516928
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Does proton-vpn-local-agent have an executable? If so please add `mainProgram`.
> > 
> > 
> > To my knowledge, it doesn't. The main repository just compiles the library in rust and documents how to add it to your python site-packages.
> 
> Then why was it ever a top-level attribute?

The fault for that is on me. I wasn't aware at the time of packaging that this will only be a python library. Sorry about this.
