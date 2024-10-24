From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qodana-cli: init at 2024.1.8
Date: Thu, 24 Oct 2024 07:54:51 +0000
Message-ID: <331073.rc1814460217@nixpkgs.nixlore.dev>
In-Reply-To: <331073.patch.d3ec53a6d040@nixpkgs.nixlore.dev>
References: <331073@nixpkgs.nixlore.dev> <331073.patch.d3ec53a6d040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331073#discussion_r1814460217
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qo/qodana-cli/package.nix b/pkgs/by-name/qo/qodana-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    aarch64-darwin = {
> +      filename = "qodana_darwin_arm64";
> +      hash = "sha256-uAFn9aT/LAVGcbmFqx3MTVnRSchv0RVZNVQ61NBceqc=";
> +    };
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  version = "2024.1.8";

```suggestion
  version = "2024.2.5";
```
New version released by now
