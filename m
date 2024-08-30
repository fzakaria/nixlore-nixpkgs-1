From: "hansfbaier" <hansfbaier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Fri, 30 Aug 2024 00:48:43 +0000
Message-ID: <336646.rc1737571698@nixpkgs.nixlore.dev>
In-Reply-To: <336646.rc1734979028@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev> <336646.rc1734979028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#discussion_r1737571698
X-GitHub-Login: hansfbaier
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

@bgamari: I put in @thoughtpolice, because seems to be everywhere.
I am not sure if I have the necessary experience in maintaining this.
But I basically might volunteer, but you seem to have much more flight time with doing this.
