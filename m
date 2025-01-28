From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Tue, 28 Jan 2025 23:33:30 +0000
Message-ID: <354733.rc1933004271@nixpkgs.nixlore.dev>
In-Reply-To: <354733.patch.a09d941ad719@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.patch.a09d941ad719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1933004271
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-vox/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-vox/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "xontrib-vox";
> +    rev = version;
> +    hash = "sha256-OB1O5GZYkg7Ucaqak3MncnQWXhMD4BM4wXsYCDD0mhk=";
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace '"xonsh>=0.12.5"' ""

```suggestion
      --replace-fail '"xonsh>=0.12.5"' ""
```
