From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-app: init at 4.2.0
Date: Mon, 23 Dec 2024 15:30:37 +0000
Message-ID: <367650.rc1895871469@nixpkgs.nixlore.dev>
In-Reply-To: <367650.rc1895856995@nixpkgs.nixlore.dev>
References: <367650@nixpkgs.nixlore.dev> <367650.rc1895856995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367650#discussion_r1895871469
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      or (throw "notion-app: unsupported system ${stdenvNoCC.targetPlatform.system}");
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "notion-app";
> +
> +  version = info.version;
> +
> +  meta = {

That's what all packages do since before I joined here in 2021.
