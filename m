From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unibear: init at 0.4.2
Date: Mon, 02 Jun 2025 13:37:43 +0000
Message-ID: <413207.c2930776925@nixpkgs.nixlore.dev>
In-Reply-To: <413207@nixpkgs.nixlore.dev>
References: <413207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413207#issuecomment-2930776925
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Are you using an apple device? On linux it works without any mods. But I can also try to run autpatch.
> 
> No, this is running NixOS 25.05.

I think I have `libgcc` setup with `nix-ld`, so it finds the needed libraries. I will try to add the missing `libgcc_s.so.1` dependency :)
