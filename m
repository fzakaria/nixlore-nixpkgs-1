From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nom: init at 2.0.2
Date: Sun, 12 Nov 2023 14:43:39 +0000
Message-ID: <266742.rc1390425190@nixpkgs.nixlore.dev>
In-Reply-To: <266742.rc1390415575@nixpkgs.nixlore.dev>
References: <266742@nixpkgs.nixlore.dev> <266742.rc1390415575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266742#discussion_r1390425190
X-GitHub-Login: nadir-ishiguro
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

Like this?
