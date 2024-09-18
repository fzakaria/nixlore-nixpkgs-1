From: "Iorvethe" <Iorvethe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klevernotes: init at 1.0.0
Date: Wed, 18 Sep 2024 07:41:05 +0000
Message-ID: <342645.rc1764556870@nixpkgs.nixlore.dev>
In-Reply-To: <342645.rc1764368067@nixpkgs.nixlore.dev>
References: <342645@nixpkgs.nixlore.dev> <342645.rc1764368067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342645#discussion_r1764556870
X-GitHub-Login: Iorvethe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/klevernotes/default.nix b/pkgs/kde/misc/klevernotes/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  extraBuildInputs = [
> +    kio
> +    qtsvg
> +    qtwebengine
> +  ];
> +
> +  meta.license = [ lib.licenses.gpl3Plus ];

My bad, I didn’t see this part of the repo and took the license from the product homepage only. I added most of them, except the FSFAP which it seems isn’t in `lib.licenses`. Should I create another MR which adds it there and then here, or simply define it locally?
