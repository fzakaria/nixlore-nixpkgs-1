From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krohnkite: init at 0.9.7
Date: Mon, 09 Sep 2024 05:28:38 +0000
Message-ID: <340606.rc1749584056@nixpkgs.nixlore.dev>
In-Reply-To: <340606.patch.5757e527383d@nixpkgs.nixlore.dev>
References: <340606@nixpkgs.nixlore.dev> <340606.patch.5757e527383d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340606#discussion_r1749584056
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  installPhase = ''
> +    kpackagetool6 --type=KWin/Script --install=$src --packageroot=$out/share/kwin/scripts
> +  '';
> +
> +  meta = {
> +    description = "Dynamic Tiling Extension for KWin 6";
> +    homepage = "https://github.com/anametologin/krohnkite";

And this doesn't match where we're fetching from, too...
