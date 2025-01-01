From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satyrographos: init at 0.0.2.13
Date: Wed, 01 Jan 2025 11:34:32 +0000
Message-ID: <345651.rc1900379077@nixpkgs.nixlore.dev>
In-Reply-To: <345651.rc1818131766@nixpkgs.nixlore.dev>
References: <345651@nixpkgs.nixlore.dev> <345651.rc1818131766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345651#discussion_r1900379077
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satyrographos/package.nix b/pkgs/by-name/sa/satyrographos/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/na4zagin3/satyrographos/releases/tag/${src.rev}";
> +    description = "Package manager for SATySFi";
> +    homepage = "https://github.com/na4zagin3/satyrographos";
> +    maintainers = with lib.maintainers; [ momeemt ];
> +    mainProgram = "satyrographos";
> +    license = lib.licenses.lgpl3Only;

Thanks for pointing this out, and sorry for the delay in responding (I missed your comment).
I have fixed it.
