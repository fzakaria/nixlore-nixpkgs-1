From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.siphash24: init at 1.7
Date: Sun, 02 Mar 2025 18:53:55 +0000
Message-ID: <386440.rc1976692244@nixpkgs.nixlore.dev>
In-Reply-To: <386440@nixpkgs.nixlore.dev>
References: <386440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386440#discussion_r1976692244
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcstdaux/package.nix b/pkgs/by-name/li/libcstdaux/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "c-stdaux";
> +    tag = "v${version}";
> +    sha256 = "sha256-MsnuEyVCmOIr/q6I1qyPsNXp48jxIEcXoYLHbOAZtW0=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkgs.meson
> +    pkg-config

```suggestion
    meson
```
