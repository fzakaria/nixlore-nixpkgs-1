From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequential: init at 2.6.0
Date: Fri, 16 May 2025 13:55:04 +0000
Message-ID: <405429.rc2093102824@nixpkgs.nixlore.dev>
In-Reply-To: <405429.rc2092681555@nixpkgs.nixlore.dev>
References: <405429@nixpkgs.nixlore.dev> <405429.rc2092681555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405429#discussion_r2093102824
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequential/package.nix b/pkgs/by-name/se/sequential/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mkdir -p $out/Applications/Sequential.app
> +    cp -R Sequential.app $out/Applications
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A macOS native comic reader and image viewer";

Fixed 👍
