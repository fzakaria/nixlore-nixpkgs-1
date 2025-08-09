From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] framework-plymouth: init at 0-unstable-2021-12-20
Date: Sat, 09 Aug 2025 09:37:58 +0000
Message-ID: <396483.rc2264633712@nixpkgs.nixlore.dev>
In-Reply-To: <396483.patch.7ab29bab9528@nixpkgs.nixlore.dev>
References: <396483@nixpkgs.nixlore.dev> <396483.patch.7ab29bab9528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396483#discussion_r2264633712
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/framework-plymouth/package.nix b/pkgs/by-name/fr/framework-plymouth/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src = fetchFromSourcehut {
> +    owner = "~jameskupke";
> +    repo = "framework-plymouth-theme";
> +    rev = "b801f5bbf41df1cd3d1edeeda31d476ebf142f67";
> +    hash = "sha256-TuD+qHQ6+csK33oCYKfWRtpqH6AmYqvZkli0PtFm8+8=";
> +  };
> +
> +  sourceRoot = "source/framework";

```suggestion
  sourceRoot = "${src.name}/framework";
```
