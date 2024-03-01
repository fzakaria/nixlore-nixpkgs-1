From: "ghthor" <ghthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tabby: init at 0.7.0 take 2
Date: Fri, 01 Mar 2024 00:01:24 +0000
Message-ID: <291744.rc1508326016@nixpkgs.nixlore.dev>
In-Reply-To: <291744.rc1508256273@nixpkgs.nixlore.dev>
References: <291744@nixpkgs.nixlore.dev> <291744.rc1508256273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291744#discussion_r1508326016
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    "--release"
> +    "--package" "tabby"
> +  ] ++ lib.optional nvidia [
> +    "--features" "cuda"
> +  ];
> +
> +  OPENSSL_NO_VENDOR = 1;
> +

It does!

```
ghthor in 🌐 cryptnix in ~ 
❯ /nix/store/cax954rdysddzsqcizjn5ix6gsqikcz7-tabby-0.7.0/bin/tabby --version
tabby 0.7.0

Thu Feb 29 19:00:40 2024 exit 0 🟢
```
