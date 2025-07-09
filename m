From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] nixos/amdgpu: add overdrive and ppfeaturemask option
Date: Wed, 09 Jul 2025 15:56:52 +0000
Message-ID: <423337.c3053180965@nixpkgs.nixlore.dev>
In-Reply-To: <423337@nixpkgs.nixlore.dev>
References: <423337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423337#issuecomment-3053180965
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We should also add it to 25.05 release notes though.
> 
> Sure. Does that need to go to master and then be backported, or should I just amend this commit?

I think it should be part of the conflict resolution, so amending the commit. The automated review will then tell us the diff - and we can see immediately that the same hunk was moved to a different file.
