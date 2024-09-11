From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Wed, 11 Sep 2024 06:46:03 +0000
Message-ID: <336646.rc1753257980@nixpkgs.nixlore.dev>
In-Reply-To: <336646.patch.05c82673cae3@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev> <336646.patch.05c82673cae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#discussion_r1753257980
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scopehal-apps/package.nix b/pkgs/by-name/sc/scopehal-apps/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +      --replace '"/share/' '"/../share/'
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.ngscopeclient.org/";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ bgamari ];
> +    platforms = lib.platforms.linux;

missing `mainProgram` and `description`
