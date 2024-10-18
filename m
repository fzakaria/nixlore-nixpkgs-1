From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotestsum: 1.11.0 -> 1.12.0
Date: Fri, 18 Oct 2024 17:01:38 +0000
Message-ID: <349366.c2422890042@nixpkgs.nixlore.dev>
In-Reply-To: <349366@nixpkgs.nixlore.dev>
References: <349366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349366#issuecomment-2422890042
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the package isn't missing on master?
> 
> Oh, it looks like the file just changed locations
> 
> * and it looks like you already updated it to 1.12.0 https://github.com/NixOS/nixpkgs/blob/3690f44e4e66ae937e947b7c88baaff1036056f7/pkgs/by-name/go/gotestsum/package.nix
> 
> I'll close this PR then?

No keep the PR, that update was before the 1.12.0 release so it's unstable. you just need to fix the PR so we can merge it.
