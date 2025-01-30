From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Thu, 30 Jan 2025 07:27:41 +0000
Message-ID: <354733.rc1935131751@nixpkgs.nixlore.dev>
In-Reply-To: <354733.patch.65fa4335a0c9@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.patch.65fa4335a0c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1935131751
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-whole-word-jumping/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-whole-word-jumping/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    setuptools
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  checkInputs = [

```suggestion
  nativeCheckInputs = [
```
