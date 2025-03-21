From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.1.2
Date: Fri, 21 Mar 2025 21:04:17 +0000
Message-ID: <391823.rc2008327811@nixpkgs.nixlore.dev>
In-Reply-To: <391823.patch.40b6b9ac860a@nixpkgs.nixlore.dev>
References: <391823@nixpkgs.nixlore.dev> <391823.patch.40b6b9ac860a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391823#discussion_r2008327811
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  meta = {
> +    description = "Blazing-fast system monitoring for your desktop";
> +    homepage = "https://github.com/Abdenasser/neohtop";
> +    changelog = "https://github.com/Abdenasser/neohtop/releases/tag/${src.tag}";
> +    mainProgram = "NeoHtop";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

Is there a reason why darwin is not included? Upstream readme suggests that it should run on darwin as well
