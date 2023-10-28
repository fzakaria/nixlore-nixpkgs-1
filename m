From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] dart: Use Nix instead of Pub
Date: Sat, 28 Oct 2023 15:07:22 +0000
Message-ID: <263345.c1783841938@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345#issuecomment-1783841938
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 263345` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 4 packages marked as broken and skipped:
> 
>     * rstudio
> 
>     * rstudio-server
> 
>     * rstudioServerWrapper
> 
>     * rstudioWrapper
> 
> 
> 2 packages failed to build:
> 
>     * fluffychat
> 
>     * fluffychat.pubcache
> 
> 
> 24 packages built:
> 
>     * dart-sass
> 
>     * dart-sass.pubcache
> 
>     * discourse
> 
>     * discourseAllPlugins
> 
>     * domine
> 
>     * domine.pubcache
> 
>     * expidus.file-manager
> 
>     * expidus.file-manager.pubcache
> 
>     * firmware-updater
> 
>     * firmware-updater.pubcache
> 
>     * flutter
> 
>     * flutter-unwrapped
> 
>     * hover
> 
>     * protoc-gen-dart
> 
>     * protoc-gen-dart.pubcache
> 
>     * python310Packages.nbdev
> 
>     * python310Packages.nbdev.dist
> 
>     * python311Packages.nbdev
> 
>     * python311Packages.nbdev.dist
> 
>     * quarto
> 
>     * quartoMinimal
> 
>     * shopware-cli
> 
>     * yubioath-flutter
> 
>     * yubioath-flutter.pubcache

`fluffychat` is broken because `libsecret` is failing tests on master, but it's fine on this branch.
