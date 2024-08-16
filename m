From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: use outputChecks
Date: Fri, 16 Aug 2024 10:27:44 +0000
Message-ID: <334915.c2293254504@nixpkgs.nixlore.dev>
In-Reply-To: <334915@nixpkgs.nixlore.dev>
References: <334915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334915#issuecomment-2293254504
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> See also the warning section at https://nix.dev/manual/nix/2.24/language/advanced-attributes#adv-attr-structuredAttrs

thanks for the pointer pretty cool !
 
> I don't think that's necessary: it's mostly vimplugins being rebuilt.

I used to think like that but I thin the sheer number of jobs is already a problem to scheduling. And the darwin builder is already slow enough as it is. This PR is not critical, it's not a problem to wait for it I think
