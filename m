From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Thu, 17 Jul 2025 15:32:41 +0000
Message-ID: <347353.rc2213678234@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc2213634912@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc2213634912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2213678234
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Self-hosted collaborative bookmark manager to collect, organize, and preserve webpages, articles, and more...";
> +    homepage = "https://linkwarden.app/";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ jvanbruegge ];
> +    platforms = [ "x86_x64-linux" ];

of course, that is a silly typo. Fixed it now
