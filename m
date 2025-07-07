From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanri: init at 0.8.1
Date: Mon, 07 Jul 2025 14:13:22 +0000
Message-ID: <422496.rc2190236183@nixpkgs.nixlore.dev>
In-Reply-To: <422496.rc2189025192@nixpkgs.nixlore.dev>
References: <422496@nixpkgs.nixlore.dev> <422496.rc2189025192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422496#discussion_r2190236183
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanri/package.nix b/pkgs/by-name/ka/kanri/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  preBuild = ''
> +    yarn --offline generate
> +  '';
> +
> +  meta = {
> +    description = "Modern, minimalist Kanban board that works offline";
> +    homepage = "https://www.kanriapp.com/";
> +    license = lib.licenses.gpl3;

> The Kanri logo, name and other branding are NOT open source, full copyright belongs to trobonox.

I think they meant the art pieces, not the assets with them. Assets seem to be licensed under [GPL-3.0-or-later](https://github.com/kanriapp/kanri/blob/main/src-tauri/icons/icon.png.license)
