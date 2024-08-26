From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: init at 0.40.4
Date: Mon, 26 Aug 2024 01:24:29 +0000
Message-ID: <337331.rc1730499331@nixpkgs.nixlore.dev>
In-Reply-To: <337331.rc1730498364@nixpkgs.nixlore.dev>
References: <337331@nixpkgs.nixlore.dev> <337331.rc1730498364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337331#discussion_r1730499331
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursor/package.nix b/pkgs/by-name/cu/cursor/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/
> +    cp -r bin $out/bin
> +
> +    mkdir -p $out/share/cursor
> +    cp -a ${appimageContents}/locales $out/share/${pname}

Thought I'd gotten that one. Sorry.
