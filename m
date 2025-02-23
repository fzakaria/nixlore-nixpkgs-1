From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra-html5: init at v17
Date: Sun, 23 Feb 2025 23:38:52 +0000
Message-ID: <384529.rc1966931680@nixpkgs.nixlore.dev>
In-Reply-To: <384529.patch.23feadf51545@nixpkgs.nixlore.dev>
References: <384529@nixpkgs.nixlore.dev> <384529.patch.23feadf51545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384529#discussion_r1966931680
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    python3
> +    uglify-js
> +  ];
> +  installPhase = "python $src/setup.py install $out /share/xpra/www /share/xpra/www";
> +
> +  meta = with lib; {
> +    homepage = "https://xpra.org/";
> +    downloadPage = "https://xpra.org/src/";

```suggestion
    downloadPage = "https://github.com/Xpra-org/xpra-html5";
```
