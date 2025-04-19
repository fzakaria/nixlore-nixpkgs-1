From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kahip: init at 3.18
Date: Sat, 19 Apr 2025 21:34:03 +0000
Message-ID: <400133.rc2051583946@nixpkgs.nixlore.dev>
In-Reply-To: <400133.patch.9c1b7551e61a@nixpkgs.nixlore.dev>
References: <400133@nixpkgs.nixlore.dev> <400133.patch.9c1b7551e61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400133#discussion_r2051583946
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kahip/package.nix b/pkgs/by-name/ka/kahip/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILDPYTHONMODULE" pythonSupport)
> +    (lib.cmakeBool "64BITMODE" isILP64)
> +  ];
> +
> +  meta = {
> +    homepage = "https://kahip.github.io/";

```suggestion
    homepage = "https://kahip.github.io/";
    downloadPage = "https://github.com/KaHIP/KaHIP/";
    changelog = "https://github.com/KaHIP/KaHIP/releases/tag/v${finalAttrs.version}";
```
