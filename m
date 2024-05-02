From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csharpier: 0.27.2 -> 0.28.2
Date: Thu, 02 May 2024 12:10:44 +0000
Message-ID: <308219.r2035571892@nixpkgs.nixlore.dev>
In-Reply-To: <308219@nixpkgs.nixlore.dev>
References: <308219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308219#pullrequestreview-2035571892
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
deleting unused links...
note: currently hard linking saves 0.00 MiB
copying path '/nix/store/24nw7f84q1id5nx9nvk03zicmhmqjijn-dotnet-sdk-6.0.421-deps-nuget-deps' from 'https://cache.nixos.org'...
copying path '/nix/store/cxkaif75fk27a1v3zy89km9zm9vm2qnj-lld-16.0.6' from 'https://cache.nixos.org'...
copying path '/nix/store/i3ln31ykmarv088z9wavxg9phwyfpfw2-clang-16.0.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/g1mc9nvkxp2gklcjaj4ihq7m7qv60xnn-llvm-16.0.6' from 'https://cache.nixos.org'...
building '/nix/store/5imkcgyj018gp7lvi3jjlkfld333bnx7-csharpier-0.28.2-dependencies-source.drv'...
copying path '/nix/store/im9bq64cbq5wij0lgyj3fx7lm5612m59-dotnet-sdk-6.0.421-source' from 'https://cache.nixos.org'...
copying path '/nix/store/f7jq0ap58w89wnj0aqqxilg11lwjcn5l-llvm-binutils-16.0.6' from 'https://cache.nixos.org'...
error: writing to file: No space left on device
error: some substitutes for the outputs of derivation '/nix/store/9zaz5hv457x7cqhv9yzmn033kwc9mxis-clang-16.0.6.drv' failed (usually happens due to networking issues); try '--fallback' to build derivation from source
error: some substitutes for the outputs of derivation '/nix/store/sbq8flppmwzxs45iqvfy6lgy1pfbg9qb-clang-wrapper-16.0.6.drv' failed (usually happens due to networking issues); try '--fallback' to build derivation from source
running auto-GC to free 53295439872 bytes
waiting for the big garbage collector lock...
building '/nix/store/gq2n19cbz0n5axk5p4rfr0k2dr0yl0s6-csharpier-0.28.2-nuget-source.drv'...
/nix/store/im9bq64cbq5wij0lgyj3fx7lm5612m59-dotnet-sdk-6.0.421-source/share:
licenses: /nix/store/pjajx1j2dwhvsvx8kj21bryv7kqrm5y8-csharpier-0.28.2-dependencies-source/share/licenses
error: 2 dependencies of derivation '/nix/store/w6cv68jc20g93nxwrhkbgrwa33kr3rcx-dotnet-configure-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cg5qkj8i4m9wy02jp47hlismhsnf0lav-csharpier-0.28.2.drv' failed to build
```

Seems darwin builder is too busy 😅 but since you've tested on aarch64-darwin I'll assume it works

Reviewed-by: Aleksanaa <Aleksanaa@users.noreply.github.com>
