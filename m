From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: necessity of `meta.mainProgram`
Date: Tue, 16 Jan 2024 09:50:39 +0000
Message-ID: <281276.c1893401567@nixpkgs.nixlore.dev>
In-Reply-To: <281276@nixpkgs.nixlore.dev>
References: <281276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281276#issuecomment-1893401567
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For any package that exposes a "main" binary.
> > In this case, even a package like xterm (which is a top-level attribute in Nixpkgs called xterm), would also be
> > required to set meta.mainProgram = "xterm".
> 
> this is correct

I interpret that mainProgram is required for any derivation that has something executable in $out/bin
