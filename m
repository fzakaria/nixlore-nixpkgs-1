From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oklch-color-picker: init at 2.2.1
Date: Sun, 22 Jun 2025 15:40:46 +0000
Message-ID: <419020.rc2160384685@nixpkgs.nixlore.dev>
In-Reply-To: <419020.patch.18748c7d12b5@nixpkgs.nixlore.dev>
References: <419020@nixpkgs.nixlore.dev> <419020.patch.18748c7d12b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419020#discussion_r2160384685
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/oklch-color-picker/package.nix b/pkgs/by-name/ok/oklch-color-picker/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A color picker for Oklch";
> +    longDescription = ''
> +      A standalone color picker application using the Oklch
> +      colorspace (based on Oklab)
> +    '';
> +    homepage = "https://github.com/eero-lehtinen/oklch-color-picker";

```suggestion
    homepage = "https://github.com/eero-lehtinen/oklch-color-picker";
    changelog = "https://github.com/eero-lehtinen/oklch-color-picker/releases/tag/${version}";
```
