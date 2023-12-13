From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: allow specifying the lib argument to nixosSystem
Date: Wed, 13 Dec 2023 12:35:53 +0000
Message-ID: <273942.c1853839717@nixpkgs.nixlore.dev>
In-Reply-To: <273942@nixpkgs.nixlore.dev>
References: <273942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273942#issuecomment-1853839717
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Some configs rely on being able to pass their own lib argument into nixosSystem
> 
> They really shouldn't. What's the problem with those configs? EDIT: I'd prefer to fix the root cause. Setting `lib` is prone to conflicts.

Why is that problematic? How would you suggest adding functions to lib then so that they are included in the lib that's passed as a module argument?
It seems to me that there should be an easy way to apply extra overlays to lib and use that modified lib everywhere.
