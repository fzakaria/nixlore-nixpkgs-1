From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneanime: init at 1.3.6
Date: Thu, 05 Dec 2024 16:33:22 +0000
Message-ID: <361485.rc1871712088@nixpkgs.nixlore.dev>
In-Reply-To: <361485.rc1871692581@nixpkgs.nixlore.dev>
References: <361485@nixpkgs.nixlore.dev> <361485.rc1871692581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361485#discussion_r1871712088
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneanime/package.nix b/pkgs/by-name/on/oneanime/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +  meta = {
> +    description = "Anime1 third-party client with bullet screen";
> +    homepage = "https://github.com/Predidit/oneAnime";
> +    mainProgram = "oneanime";
> +    license = with lib.licenses; [ gpl3Plus ];
> +    maintainers = with lib.maintainers; [ aucub ];
> +    platforms = [ "x86_64-linux" ];

I see. Please add a comment
