From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sddm-tokyo-night: init at 0-unstable-2023-06-13
Date: Thu, 31 Jul 2025 06:05:48 +0000
Message-ID: <404816.rc2244432626@nixpkgs.nixlore.dev>
In-Reply-To: <404816.patch.16859b9f186b@nixpkgs.nixlore.dev>
References: <404816@nixpkgs.nixlore.dev> <404816.patch.16859b9f186b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404816#discussion_r2244432626
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sddm-tokyo-night/default.nix b/pkgs/data/themes/sddm-tokyo-night/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = {
> +    description = "Tokyo Night for SDDM";
> +    homepage = "https://github.com/${src.owner}/${src.repo}";
> +    license = lib.licenses.lgpl21;
> +
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ tohmais ];
> +  };

```suggestion
  meta = {
    description = "Tokyo Night for SDDM";
    homepage = "https://github.com/siddrs/tokyo-night-sddm";
    license = with lib.licenses [ lgpl21 gpl3Plus ];
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ tohmais ];
  };
```
