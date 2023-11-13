From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nom: init at 2.0.2
Date: Mon, 13 Nov 2023 16:26:38 +0000
Message-ID: <266742.rc1391353237@nixpkgs.nixlore.dev>
In-Reply-To: <266742.rc1390415575@nixpkgs.nixlore.dev>
References: <266742@nixpkgs.nixlore.dev> <266742.rc1390415575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266742#discussion_r1391353237
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/nom/default.nix b/pkgs/applications/networking/feedreaders/nom/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/guyfedwards/nom";
> +    description = "RSS reader for the terminal ";
> +    platforms = platforms.linux ++ platforms.darwin;
> +    license = licenses.gpl3;
> +    maintainers = [ ];
> +  };

You need to add yourself to this file https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix
