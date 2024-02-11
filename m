From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skimpdf: init at 1.7.2
Date: Sun, 11 Feb 2024 17:15:28 +0000
Message-ID: <277052.rc1485631462@nixpkgs.nixlore.dev>
In-Reply-To: <277052.patch.4b094f515375@nixpkgs.nixlore.dev>
References: <277052@nixpkgs.nixlore.dev> <277052.patch.4b094f515375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277052#discussion_r1485631462
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skimpdf/package.nix b/pkgs/by-name/sk/skimpdf/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Skim is a PDF reader and note-taker for OS X";
> +    homepage = "https://skim-app.sourceforge.io/";
> +    license = licenses.bsd0;
> +    mainProgram = "Skim.app";
> +    maintainers = with maintainers; [ YvesStraten ];
> +    platforms = platforms.darwin;

afaik this is not builded from source, so please add `sourceProvenance`
https://nixos.org/manual/nixpkgs/stable/#sec-meta-sourceProvenance
