From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow-editor: init at 0.2.1
Date: Wed, 08 Jan 2025 12:49:47 +0000
Message-ID: <367866.rc1907135082@nixpkgs.nixlore.dev>
In-Reply-To: <367866.rc1905680135@nixpkgs.nixlore.dev>
References: <367866@nixpkgs.nixlore.dev> <367866.rc1905680135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367866#discussion_r1907135082
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow-editor/package.nix b/pkgs/by-name/fl/flow-editor/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "neurocyte";
> +    repo = "flow";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-dXWqxV66BwtjOvmreq4+u5+xBI+1v1PAep8RQBK3rlA=";
> +  };
> +  postPatch = ''
> +    ln -s ${callPackage ./build.zig.zon.nix { }} $ZIG_GLOBAL_CACHE_DIR/p

I hadn't seen his comment, thanks @DimitarNestorov. I removed it manually, I'll add an update script a bit later.
