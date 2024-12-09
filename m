From: "sernl" <sernl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yao-pkg: init at 6.1.1
Date: Mon, 09 Dec 2024 22:45:47 +0000
Message-ID: <362297.c2529697530@nixpkgs.nixlore.dev>
In-Reply-To: <362297@nixpkgs.nixlore.dev>
References: <362297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362297#issuecomment-2529697530
X-GitHub-Login: sernl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW the fixup commit should be squashed into the main commit and main commit should be rebased to _after_ the maintainer commit
> 
> In the end you should have:
> 
>     * `maintainers: add onahp`
> 
>     * `yao-pkg: init at 6.1.1`

Thanks for that, I've just done the changes. Also interesting with the build flags. I removed a few then removed them all and it still worked - so I've removed the flags completely
