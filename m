From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add 'autowrapRuntimeDeps' to append
Date: Mon, 16 Dec 2024 23:09:31 +0000
Message-ID: <358587.c2547078392@nixpkgs.nixlore.dev>
In-Reply-To: <358587@nixpkgs.nixlore.dev>
References: <358587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358587#issuecomment-2547078392
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Until we coordinate with vim such that they do the same as us, we should use autowrapRuntimeDeps for neovim plugins exclusively OR to add software we dont patch already, like the LSP servers. 
> 
> 
> 
> We can unpatch plugins later  if nixpkgs vim maintainers agree, discussion at: https://github.com/NixOS/nixpkgs/issues/352738#issuecomment-2547064119
> 
> 
> 
> I am tempted to merge under these conditions what do you think ?

I think it's an improvement to allow wrapping runtime deps instead of patching. Even if we don't handle all occurrences immediately.
