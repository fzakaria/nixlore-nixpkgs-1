From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.clang: enable structured attrs
Date: Sat, 05 Jul 2025 02:46:12 +0000
Message-ID: <422564.rc2186450465@nixpkgs.nixlore.dev>
In-Reply-To: <422564.patch.2175bbb7be77@nixpkgs.nixlore.dev>
References: <422564@nixpkgs.nixlore.dev> <422564.patch.2175bbb7be77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422564#discussion_r2186450465
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
> @@ -348,6 +348,8 @@ rec {
>            };
>            # Ensure we don't leak refs to compiler that was used to bootstrap this LLVM
>            disallowedReferences = (old.disallowedReferences or [ ]) ++ disallowedRefsForToolchain;
> +          # Enable structured attrs for separateDebugInfo, because we it is required with disallowedReferences

"because we it is required"?
