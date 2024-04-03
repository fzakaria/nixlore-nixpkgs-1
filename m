From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.cmp_yanky: init at 2023-11-16
Date: Wed, 03 Apr 2024 12:56:33 +0000
Message-ID: <301231.rc1549686367@nixpkgs.nixlore.dev>
In-Reply-To: <301231.patch.2334a2aa5310@nixpkgs.nixlore.dev>
References: <301231@nixpkgs.nixlore.dev> <301231.patch.2334a2aa5310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301231#discussion_r1549686367
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -2093,6 +2093,17 @@ final: prev:
> [...]
> +    pname = "cmp_yanky";
> +    version = "2023-11-16";
> +    src = fetchFromGitHub {
> +      owner = "chrisgrieser";
> +      repo = "cmp_yanky";
> +      rev = "c3d089186ccead26eba01023502f3eeadd7a92d2";
> +      sha256 = "sha256-jWNoKzY0x5GPFP7JsQi4nqgg1YFJV4DqxwJRqsg6KaQ=";
> +    };

Missing `meta.homepage`
