From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.macholib: init at 1.16.3
Date: Fri, 27 Sep 2024 22:34:20 +0000
Message-ID: <344926.rc1779273772@nixpkgs.nixlore.dev>
In-Reply-To: <344926.patch.ab3b27222861@nixpkgs.nixlore.dev>
References: <344926@nixpkgs.nixlore.dev> <344926.patch.ab3b27222861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344926#discussion_r1779273772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/macholib/default.nix b/pkgs/development/python-modules/macholib/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  preCheck = ''
> +    export PATH="$PATH:$out/bin"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Analyze and edit Mach-O headers, the executable format used by Mac OS X.";

```suggestion
    description = "Analyze and edit Mach-O headers, the executable format used by Mac OS";
```
