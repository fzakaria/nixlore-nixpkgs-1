From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudprober: init at 0.14.0
Date: Mon, 12 May 2025 16:09:56 +0000
Message-ID: <406437.rc2085017365@nixpkgs.nixlore.dev>
In-Reply-To: <406437.patch.1006aa8448ce@nixpkgs.nixlore.dev>
References: <406437@nixpkgs.nixlore.dev> <406437.patch.1006aa8448ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406437#discussion_r2085017365
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudprober/package.nix b/pkgs/by-name/cl/cloudprober/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "cloudprober";
> +    rev = "v${version}";
> +    sha256 = "sha256-t32mALyxtapPSzf/pNG0MGS2jjq0Dwm31qQZAlZI5zE=";
> +  };
> +  vendorHash = "sha256-u/glcoLlNXDEWFblnuvRHK9mUNCXTsfcWR+FDsJeOOA=";
> +
> +  meta = with lib; {
> +    description = "An active monitoring software to detect failures before your customers do";

```suggestion
    description = "Active monitoring software to detect failures before your customers do";
```
