From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package readd request: Logseq
Date: Wed, 12 Mar 2025 12:40:16 +0000
Message-ID: <389011.c2717757142@nixpkgs.nixlore.dev>
In-Reply-To: <389011@nixpkgs.nixlore.dev>
References: <389011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389011#issuecomment-2717757142
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fwiw, this seems to work:
> 
>     1. Download and extract the Linux zip file from the Logseq Github
> 
>     2. `nix-shell -p electron`
> 
>     3. `electron Logseq-linux-x64/resources/app`
> 
> 
> It seems to me a Nix package could do that.

This is what was done. Only with `electron_27` instead of `electron`. Maybe it would have been as simple as using the later `electron` versions. But maybe there are ABI differences that would cause it to break. I haven't checked.
