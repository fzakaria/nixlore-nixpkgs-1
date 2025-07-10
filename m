From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Thu, 10 Jul 2025 11:29:47 +0000
Message-ID: <419255.c3057056578@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3057056578
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * write custom logic to transform a package lock file into the generalized format
> 
> * feed the data in the generalized format into the fetcher, which produces a generalized output format
> 
> * write custom logic to transform the file paths in the generalized output format into the file structure required by the language's package manager.

Yes i assumed this.

> need an interface provided by deno where we can feed in our nix store paths with the fetched data and it will produce the directory structure it needs.

Thats what i ment with the original comment. How do you think of solving this? My proposal was to try using deno itself, to avoid complexity, unsure if deno has some interfaces to support it.
