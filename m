From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objdiff: init at 2.0.0
Date: Thu, 05 Sep 2024 09:43:48 +0000
Message-ID: <335478.rc1745149579@nixpkgs.nixlore.dev>
In-Reply-To: <335478.rc1741918816@nixpkgs.nixlore.dev>
References: <335478@nixpkgs.nixlore.dev> <335478.rc1741918816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335478#discussion_r1745149579
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objdiff/package.nix b/pkgs/by-name/ob/objdiff/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    description = "Local diffing tool for decompilation projects";
> +    homepage = "https://github.com/encounter/objdiff";
> +    changelog = "https://github.com/encounter/objdiff/releases/tag/v${version}";
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ roblabla ];

Fixed.
