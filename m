From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Mon, 29 Apr 2024 14:22:33 +0000
Message-ID: <298641.rc1583177802@nixpkgs.nixlore.dev>
In-Reply-To: <298641.patch.17f3d2047802@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev> <298641.patch.17f3d2047802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#discussion_r1583177802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netdata-pandas/default.nix b/pkgs/development/python-modules/netdata-pandas/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "netdata-pandas";
> +    rev = "v${version}";
> +    hash = "sha256-AXt8BKWyM3glm5hrRryb+vBzs3z2x61HhbR6DDZkh9o=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel

```suggestion
```
