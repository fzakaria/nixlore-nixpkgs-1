From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steampipePackages.steampipe-plugins-aws: init at 0.132.0
Date: Wed, 05 Jun 2024 21:09:06 +0000
Message-ID: <299274.rc1628441414@nixpkgs.nixlore.dev>
In-Reply-To: <299274.patch.d9e0c501b1a3@nixpkgs.nixlore.dev>
References: <299274@nixpkgs.nixlore.dev> <299274.patch.d9e0c501b1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299274#discussion_r1628441414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-github/default.nix b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-github/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  doCheck = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    cp $GOPATH/bin/${pname} $out/${pname}.plugin

```suggestion
    cp $GOPATH/bin/steampipe-plugin-github $out/steampipe-plugin-github.plugin
```
