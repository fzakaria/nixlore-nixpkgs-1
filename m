From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixivfe: init
Date: Tue, 07 May 2024 11:03:40 +0000
Message-ID: <308720.rc1592287035@nixpkgs.nixlore.dev>
In-Reply-To: <308720.rc1592196674@nixpkgs.nixlore.dev>
References: <308720@nixpkgs.nixlore.dev> <308720.rc1592196674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308720#discussion_r1592287035
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixivfe/package.nix b/pkgs/by-name/pi/pixivfe/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  vendorHash = "sha256-QapDR964Tn+RxXdkGqCQXacdmlSapF841Y84n4d/6VI=";
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  # PixivFE require files from source code
> +  postInstall = ''
> +    wrapProgram $out/bin/pixivfe \
> +      --chdir ${src}

Hmm, what benefits does it give?

I think the wrapper is fine in this case.
