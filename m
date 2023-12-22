From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: init at 0.14.171
Date: Fri, 22 Dec 2023 12:12:00 +0000
Message-ID: <275556.rc1435005624@nixpkgs.nixlore.dev>
In-Reply-To: <275556.rc1434986859@nixpkgs.nixlore.dev>
References: <275556@nixpkgs.nixlore.dev> <275556.rc1434986859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275556#discussion_r1435005624
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  meta = {
> +    homepage = "https://tigerbeetle.com/";
> +    description = "The distributed financial transactions database designed for mission critical safety and performance.";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ danielsidhion ];
> +    platforms = lib.platforms.linux;

Thanks for checking it!
