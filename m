From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonhax: init at 1.0.5
Date: Thu, 09 Jan 2025 01:00:21 +0000
Message-ID: <369861.rc1908052147@nixpkgs.nixlore.dev>
In-Reply-To: <369861.patch.ab1204628587@nixpkgs.nixlore.dev>
References: <369861@nixpkgs.nixlore.dev> <369861.patch.ab1204628587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369861#discussion_r1908052147
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonhax/package.nix b/pkgs/by-name/pr/protonhax/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = {
> +    description = "Run programs inside your game proton's environment";
> +    homepage = "https://github.com/jcnils/protonhax";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ shringe ];
> +    mainProgram = "protonhax";
> +    platforms = lib.platforms.all;
> +  };

(nitpick: the `meta` block is usually at the end of the file)
