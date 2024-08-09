From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] leftwm-theme: init at 0.1.2, leftwm-config: init at 0-unstable-2024-03-23
Date: Fri, 09 Aug 2024 13:11:26 +0000
Message-ID: <317805.rc1711439096@nixpkgs.nixlore.dev>
In-Reply-To: <317805.patch.8f8d42c893e8@nixpkgs.nixlore.dev>
References: <317805@nixpkgs.nixlore.dev> <317805.patch.8f8d42c893e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317805#discussion_r1711439096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leftwm-theme/package.nix b/pkgs/by-name/le/leftwm-theme/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  env = {
> +    OPENSSL_NO_VENDOR = 1;
> +  };
> +
> +  meta = {
> +    description = "A theme manager for LeftWM";

```suggestion
    description = "Theme manager for LeftWM";
```
