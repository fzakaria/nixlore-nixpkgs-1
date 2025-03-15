From: "ejiektpobehuk" <ejiektpobehuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anakron: init at 0.3.1
Date: Sat, 15 Mar 2025 20:33:22 +0000
Message-ID: <389852.rc1997296803@nixpkgs.nixlore.dev>
In-Reply-To: <389852.rc1997240875@nixpkgs.nixlore.dev>
References: <389852@nixpkgs.nixlore.dev> <389852.rc1997240875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389852#discussion_r1997296803
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anakron/package.nix b/pkgs/by-name/an/anakron/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mkfontdir "$d"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A thicc retrofuturistic bitmap font made for the modern screen";
> +    homepage = "https://github.com/molarmanful/ANAKRON";

Suggestion accepted
