From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Wed, 02 Oct 2024 13:23:58 +0000
Message-ID: <345652.rc1784525022@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#discussion_r1784525022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omada-sdn-controller/package.nix b/pkgs/by-name/om/omada-sdn-controller/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +      NIX_HASH=$(nix hash to-sri sha256:$(nix-prefetch-url $NEW_DOWNLOAD_URL))
> +      update-source-version "${pname}" "$NEW_VERSION" "$NIX_HASH" "$NEW_DOWNLOAD_URL"
> +    '';
> +  };
> +
> +  meta = with lib; {
> +    description = "Omada SDN Controller";
> +    homepage = "https://www.tp-link.com/us/support/download/omada-software-controller/";

```suggestion
    homepage = "https://www.tp-link.com/de/business-networking/omada-sdn-controller/omada-software-controller/";
```
