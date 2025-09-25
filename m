From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submodule: deprecate the submodule family
Date: Thu, 25 Sep 2025 15:06:56 +0000
Message-ID: <377718.c3334642950@nixpkgs.nixlore.dev>
In-Reply-To: <377718@nixpkgs.nixlore.dev>
References: <377718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377718#issuecomment-3334642950
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Arguably a submodule is not a module but a _configuration_, so I would suggest _subconfiguration_ if we were to rename it.
> 
> Agreed, if a little verbose.

I don't agree. Is this idea representing the implementation or is it what the user interacts with?

What is the difference between a module and a submodule for a user?

```nix
# A module
{
   imports = [];
   config = {};
   options  = {};
}
```

vs a submodule

```nix
# A submodule
{
   imports = [];
   config = {};
   options  = {};
}
```

But maybe i understand this wrong, what is the difference?
