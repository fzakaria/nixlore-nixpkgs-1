From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Wed, 28 Aug 2024 16:27:09 +0000
Message-ID: <336646.rc1734979028@nixpkgs.nixlore.dev>
In-Reply-To: <336646.patch.05c82673cae3@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev> <336646.patch.05c82673cae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#discussion_r1734979028
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scopehal-apps/package.nix b/pkgs/by-name/sc/scopehal-apps/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  cmakeFlags = [ "-DCURRENT_GIT_VERSION=${lib.substring 0 7 src.rev}" ];
> +
> +  meta = with lib; {
> +    homepage = "https://www.ngscopeclient.org/";
> +    license = licenses.bsd3;
> +    maintainers = with lib.maintainers; [
> +      thoughtpolice
> +      hansfbaier

Same question as for ffts package: does `thoughtpolice` and `hansfbaier` want to maintain this package?
