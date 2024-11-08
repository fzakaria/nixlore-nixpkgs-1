From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marktext: build from source
Date: Fri, 08 Nov 2024 08:53:37 +0000
Message-ID: <354253.rc1833956656@nixpkgs.nixlore.dev>
In-Reply-To: <354253.patch.68e8a6ef35c0@nixpkgs.nixlore.dev>
References: <354253@nixpkgs.nixlore.dev> <354253.patch.68e8a6ef35c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354253#discussion_r1833956656
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    yarn
> +    fixup-yarn-lock
> +    makeShellWrapper
> +    yarnBuildHook
> +    python311

```suggestion
    (python3.withPackages (ps: with ps; [ packaging ]))
```
