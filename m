From: "Sakooooo" <Sakooooo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unnamed-sdvx-clone: init at 0.6.0
Date: Wed, 02 Oct 2024 16:30:14 +0000
Message-ID: <345325.rc1784869333@nixpkgs.nixlore.dev>
In-Reply-To: <345325.rc1784859299@nixpkgs.nixlore.dev>
References: <345325@nixpkgs.nixlore.dev> <345325.rc1784859299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345325#discussion_r1784869333
X-GitHub-Login: Sakooooo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unnamed-sdvx-clone/package.nix b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +  meta = {
> +    description = "A game based on K-Shoot MANIA and Sound Voltex";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ sako ];
> +    platforms = with lib.platforms; linux;
> +  };
> +

done
