From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-editor-gui: init at 0.6.1
Date: Thu, 05 Sep 2024 13:45:33 +0000
Message-ID: <337931.rc1745572945@nixpkgs.nixlore.dev>
In-Reply-To: <337931.rc1744708760@nixpkgs.nixlore.dev>
References: <337931@nixpkgs.nixlore.dev> <337931.rc1744708760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337931#discussion_r1745572945
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  postInstall = ''
> +    makeWrapper ${lib.getExe electron} $out/bin/sieve-editor-gui \
> +      --add-flags $out/electron/resources/main_esm.js
> +  '';
> +
> +  meta = with lib; {
> +    description = "GUI Sieve editor";

A far better description, thank ye.
