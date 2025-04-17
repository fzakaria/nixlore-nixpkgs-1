From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jnitrace: init at 3.3.1
Date: Thu, 17 Apr 2025 08:35:37 +0000
Message-ID: <392738.rc2048502149@nixpkgs.nixlore.dev>
In-Reply-To: <392738.patch.da3e442de894@nixpkgs.nixlore.dev>
References: <392738@nixpkgs.nixlore.dev> <392738.patch.da3e442de894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392738#discussion_r2048502149
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jn/jnitrace/package.nix b/pkgs/by-name/jn/jnitrace/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    frida-python
> +    colorama
> +    hexdump
> +    setuptools
> +  ];
> +
> +  meta = {
> +    description = "A Frida based tool that traces usage of the JNI API in Android apps";

```suggestion
    description = "Frida based tool that traces usage of the JNI API in Android apps";
```
