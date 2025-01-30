From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwax: init at version 1.9
Date: Thu, 30 Jan 2025 07:27:15 +0000
Message-ID: <377421.rc1935131301@nixpkgs.nixlore.dev>
In-Reply-To: <377421.rc1934199906@nixpkgs.nixlore.dev>
References: <377421@nixpkgs.nixlore.dev> <377421.rc1934199906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377421#discussion_r1935131301
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwax/package.nix b/pkgs/by-name/xw/xwax/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://xwax.org";
> +    description = "Digital vinyl on Linux";
> +    mainProgram = "xwax";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ obsoleszenz ];
> +    platforms = platforms.linux;
> +  };

And gpl3Only instead of gpl3
