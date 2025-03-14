From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: add support for repeating settings
Date: Fri, 14 Mar 2025 16:14:35 +0000
Message-ID: <389826.c2725153381@nixpkgs.nixlore.dev>
In-Reply-To: <389826@nixpkgs.nixlore.dev>
References: <389826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389826#issuecomment-2725153381
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks! Great PR!
> > I just realized there is another file that needs to be adjusted for image building: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/image/repart.nix
> > Would be a good idea to change these lines as well:
> > https://github.com/NixOS/nixpkgs/blob/0c84b252cfa834ec699019f9123cc6601584af05/nixos/modules/image/repart.nix#L314
> > 
> > https://github.com/NixOS/nixpkgs/blob/0c84b252cfa834ec699019f9123cc6601584af05/nixos/modules/image/repart.nix#L51
> 
> Nice catch! Is there any way we could avoid "code duplication" here? Or is it fine to duplicate the changes?

It's already duplicated and these files have fundamentally different use cases even though they are both about systemd-repart. So I would just duplicate the changes and make another PR or add a commit to this one.
