From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Wed, 16 Apr 2025 03:27:19 +0000
Message-ID: <398813.rc2045935631@nixpkgs.nixlore.dev>
In-Reply-To: <398813.r2770546124@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev> <398813.r2770546124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2045935631
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph5/default.nix b/pkgs/applications/networking/geph5/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  env = {
> +    OPENSSL_NO_VENDOR = true;
> +  };
> +
> +  meta = {
> +    description = "Geph is a modular Internet censorship circumvention system designed specifically to deal with national filtering. ";
> +    homepage = "https://github.com/geph-official/geph5";

```suggestion
    homepage = "https://github.com/geph-official/geph5";
    changelog = "https://github.com/geph-official/geph5/releases/tag/geph5-client-v${finalAttrs.version}"
```
