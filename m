From: "krovuxdev" <krovuxdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sss: init at 0.1.5
Date: Thu, 14 Nov 2024 19:21:17 +0000
Message-ID: <303178.rc1842774366@nixpkgs.nixlore.dev>
In-Reply-To: <303178.rc1842609180@nixpkgs.nixlore.dev>
References: <303178@nixpkgs.nixlore.dev> <303178.rc1842609180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303178#discussion_r1842774366
X-GitHub-Login: krovuxdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sss/package.nix b/pkgs/by-name/ss/sss/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [ fontconfig freetype libxcb ];
> +
> +  meta = with lib; {
> +    description = "A CLI/Lib to take amazing screenshot of screen";
> +    mainProgram = "sss";
> +    homepage = "https://github.com/SergioRibera/sss";
> +    license = with licenses; [ asl20 mit ];
> +    maintainers = with maintainers; [ krovuxdev ];

Thank you, but I have already added myself in PR #302495,  and it hasn’t been merged yet.
