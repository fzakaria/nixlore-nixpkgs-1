From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extractpdfmark: init at 1.1.1
Date: Sun, 10 Mar 2024 17:40:34 +0000
Message-ID: <294768.rc1518907800@nixpkgs.nixlore.dev>
In-Reply-To: <294768.rc1518902815@nixpkgs.nixlore.dev>
References: <294768@nixpkgs.nixlore.dev> <294768.rc1518902815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294768#discussion_r1518907800
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extractpdfmark/package.nix b/pkgs/by-name/ex/extractpdfmark/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/trueroad/extractpdfmark";
> +    description = "Extract page mode and named destinations as PDFmark from PDF";
> +    license = licenses.gpl3Plus;
> +    maintainers = [ maintainers.samueltardieu ];

I thought this was not needed when there is only one executable, but I've set it anyway.

Thanks for the review.
