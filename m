From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra-html5: init at v17
Date: Thu, 20 Mar 2025 20:42:06 +0000
Message-ID: <384529.rc2006425653@nixpkgs.nixlore.dev>
In-Reply-To: <384529.patch.23feadf51545@nixpkgs.nixlore.dev>
References: <384529@nixpkgs.nixlore.dev> <384529.patch.23feadf51545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384529#discussion_r2006425653
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +  installPhase = "python $src/setup.py install $out /share/xpra/www /share/xpra/www";
> +
> +  meta = with lib; {
> +    homepage = "https://xpra.org/";
> +    downloadPage = "https://xpra.org/src/";
> +    description = "HTML5 client for Xpra";
> +    changelog = "https://github.com/Xpra-org/xpra-html5/releases/tag/v${version}";

If you really need version, make your derivation `rec`
