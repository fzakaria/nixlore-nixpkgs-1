From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lwjgl3: init at 3.3.6
Date: Wed, 19 Aug 2026 21:41:37 +0000
Message-ID: <389732.rc3816928523@nixpkgs.nixlore.dev>
In-Reply-To: <389732.patch.12266787af78@nixpkgs.nixlore.dev>
References: <389732@nixpkgs.nixlore.dev> <389732.patch.12266787af78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389732#discussion_r3816928523
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lw/lwjgl3/package.nix b/pkgs/by-name/lw/lwjgl3/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +  meta = {
> +    description = "Lightweight Java Game Library";
> +    homepage = "https://www.lwjgl.org/";
> +    changelog = "https://github.com/LWJGL/lwjgl3/releases/tag/${toString finalAttrs.src.tag}";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ getchoo ];
> +    platforms = lib.platforms.linux;

wouldn't this inherit jre platforms instead?
