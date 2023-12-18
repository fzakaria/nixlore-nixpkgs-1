From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caido: init at 0.29.2
Date: Mon, 18 Dec 2023 22:03:30 +0000
Message-ID: <270664.c1861763015@nixpkgs.nixlore.dev>
In-Reply-To: <270664@nixpkgs.nixlore.dev>
References: <270664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270664#issuecomment-1861763015
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 270664` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package built:
> 
>     * [x]  package path fits guidelines
> 
>     * [x]  package name fits guidelines
> 
>     * [x]  package version fits guidelines
> 
>     * [x]  package builds on x86_64-linux
> 
>     * [x]  executables tested on x86_64-linux
> 
>     * [x]  `meta.description` is set and fits guidelines
> 
>     * [x]  `meta.license` fits upstream license
> 
>     * [x]  `meta.platforms` is set
> 
>     * [x]  `meta.maintainers` is set
> 
>     * [x]  build time only dependencies are declared in `nativeBuildInputs`
> 
>     * [x]  source is fetched using the appropriate function
> 
>     * [x]  the list of `phases` is not overridden
> 
>     * [x]  when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
> 
>     * [x]  patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
> 
>     * [x]  patches that are remotely available are fetched rather than vendored
> 
> 
> Works with `WEBKIT_DISABLE_COMPOSITING_MODE=1` over x forwarding, but is blank without. Should we wrap the program with this set?

It seems to be a specific problem that target certain environments, I don't know if it's safe and worth to use this flag by default.

Edit: found [this comment](https://github.com/tauri-apps/tauri/issues/7927#issuecomment-1745162414) that say a problem with this flag.
