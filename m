From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poliedros: init at 1.0.1
Date: Sat, 03 May 2025 21:43:22 +0000
Message-ID: <402192.rc2072471547@nixpkgs.nixlore.dev>
In-Reply-To: <402192.patch.04334ae9f7d3@nixpkgs.nixlore.dev>
References: <402192@nixpkgs.nixlore.dev> <402192.patch.04334ae9f7d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402192#discussion_r2072471547
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poliedros/package.nix b/pkgs/by-name/po/poliedros/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kriptolix";
> +    repo = "Poliedros";
> +    tag = "v${version}";
> +    hash = "sha256-1lYEsfyl6ckH1TmMLRP+flnm77INiA8ntnGVWnwpLvs=";
> +  };
> +
> +  build-system = [ python3Packages.meson-python ];

```suggestion
  build-system = [ meson-python ];
```
meson-python should be imported
