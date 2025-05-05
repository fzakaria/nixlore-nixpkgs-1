From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fenics-ufl: init at 2025.1.0
Date: Mon, 05 May 2025 22:08:37 +0000
Message-ID: <403406.rc2074266077@nixpkgs.nixlore.dev>
In-Reply-To: <403406.patch.3fec1be89b1d@nixpkgs.nixlore.dev>
References: <403406@nixpkgs.nixlore.dev> <403406.patch.3fec1be89b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403406#discussion_r2074266077
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fenics-ufl/default.nix b/pkgs/development/python-modules/fenics-ufl/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "fenics";
> +    repo = "ufl";
> +    tag = version;
> +    hash = "sha256-4WKUtW6cLvgazyjp1vpDWZa54QeCbbP3LE1C3dv5QFc=";
> +  };
> +
> +  build-system = [
> +    wheel

```suggestion
```

`wheel` is likely unnecessary.
