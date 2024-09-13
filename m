From: "jatcwang" <jatcwang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instant-scala: init at 0.1.0
Date: Fri, 13 Sep 2024 09:10:32 +0000
Message-ID: <337451.rc1758493298@nixpkgs.nixlore.dev>
In-Reply-To: <337451.rc1757691780@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev> <337451.rc1757691780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451#discussion_r1758493298
X-GitHub-Login: jatcwang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/instant-scala/package.nix b/pkgs/by-name/in/instant-scala/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    bash
> +    scala-cli
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ${finalAttrs.pname} $out/bin/${finalAttrs.pname}
> +    chmod +x $out/bin/${finalAttrs.pname}

Sure I can do that. What about `version`? 
(I'm trying to learn what the best practice is - if I do want to reuse variables but still allow downstream to override)
