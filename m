From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: move to `pkgs/by-name`
Date: Tue, 02 Apr 2024 19:28:01 +0000
Message-ID: <301026.c2032944396@nixpkgs.nixlore.dev>
In-Reply-To: <301026@nixpkgs.nixlore.dev>
References: <301026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301026#issuecomment-2032944396
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a question about this, isn't RFC 140 https://github.com/nixpkgs-architecture/rfc-140/blob/master/rfcs/0140-simple-package-paths.md create an Automated migration?
> 
> For me this looks fine, but is there a reason behind the motivation of this change?

I was editing the file in `nixpkgs` then I noticed that it was not in `pkgs/by-name`. I moved it, commit and push. It took me 2 minutes to do.

I know that there's a plan to migrate things automatically, but I don't think it hurt doing it manually either.
