From: "f4z3r" <f4z3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajitPackages.sofa: init at 2024-04-30
Date: Thu, 02 May 2024 14:04:27 +0000
Message-ID: <308073.c2090582347@nixpkgs.nixlore.dev>
In-Reply-To: <308073@nixpkgs.nixlore.dev>
References: <308073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308073#issuecomment-2090582347
X-GitHub-Login: f4z3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately does not build for me:
> 
> ```
>        > Missing dependencies for sofa 0.4.0-0:
>        >    compat53 >= 0.13 (not installed)
> ```
> 
> This is rather strange as the dependency does seem to be declared.

Yup sorry, this is because compat53 is only on version 0.12.1-0 on unstable. I already fixed it on sofa itself, and released a new rockspec to luarocks. Just did not yet get to update this PR. Will do it tonight as soon as I get off from work.
