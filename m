From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: init at 0.9.19
Date: Sun, 02 Feb 2025 04:46:55 +0000
Message-ID: <378599.rc1938399450@nixpkgs.nixlore.dev>
In-Reply-To: <378599.patch.62b0d3108523@nixpkgs.nixlore.dev>
References: <378599@nixpkgs.nixlore.dev> <378599.patch.62b0d3108523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378599#discussion_r1938399450
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Modern, feature-rich ebook reader";
> +    homepage = "https://github.com/readest/readest";
> +    mainProgram = "readest";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ ];

add yourself as as a maintainer or find an adopter
