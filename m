From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lubelogger: init
Date: Fri, 11 Oct 2024 15:40:47 +0000
Message-ID: <335653.c2407673740@nixpkgs.nixlore.dev>
In-Reply-To: <335653@nixpkgs.nixlore.dev>
References: <335653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335653#issuecomment-2407673740
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hi, I think you could maybe make use of systemd's `BindPaths` to avoid copying the contents?
> 
> I think if we used a `BindPath` it would be read-only since the Nix store is read-only. What we really need is to make a union mount, but I didn't see a way to do this as part of a systemd service

Is this the only outstanding change needed?
