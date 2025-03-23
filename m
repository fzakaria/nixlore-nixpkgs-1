From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heynote: init at 2.1.3
Date: Sun, 23 Mar 2025 11:34:28 +0000
Message-ID: <391457.rc2009086455@nixpkgs.nixlore.dev>
In-Reply-To: <391457.rc2009006947@nixpkgs.nixlore.dev>
References: <391457@nixpkgs.nixlore.dev> <391457.rc2009006947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391457#discussion_r2009086455
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heynote/package.nix b/pkgs/by-name/he/heynote/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    homepage = "https://heynote.com/";
> +    license = with licenses; [
> +      mit
> +      commons-clause
> +    ];
> +    maintainers = with maintainers; [ jasoncrevier ];
> +    platforms = platforms.x86_64;
> +  };

And add `mainProgram = "heynote"` to meta
