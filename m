From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unibear: init at 0.4.2
Date: Mon, 02 Jun 2025 22:28:09 +0000
Message-ID: <413207.c2932729621@nixpkgs.nixlore.dev>
In-Reply-To: <413207@nixpkgs.nixlore.dev>
References: <413207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413207#issuecomment-2932729621
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think I have `libgcc` setup with `nix-ld`
> 
> I don't have this set up, so I can try again with your adaptions if you need.

I also tried to build it on non-NixOS systems, where no `nix-ld` is set up, and the build also works without any problems there.

Maybe this is one of these edge cases where reproducibility doesn't work... 👀
