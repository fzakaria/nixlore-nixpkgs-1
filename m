From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formatjson5: init at 0.2.6
Date: Thu, 04 Jan 2024 14:49:53 +0000
Message-ID: <278690.rc1441849734@nixpkgs.nixlore.dev>
In-Reply-To: <278690.rc1441830159@nixpkgs.nixlore.dev>
References: <278690@nixpkgs.nixlore.dev> <278690.rc1441830159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278690#discussion_r1441849734
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/formatjson5/package.nix b/pkgs/by-name/fo/formatjson5/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "0.2.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "json5format";
> +    # Not tagged, see Cargo.toml.
> +    rev = "056829990bab4ddc78c65a0b45215708c91b8628";
> +    hash = "sha256-35ftRr0XEU1AC98MiP8Q6dWIChPHcATkqPYfoVzZRmY=";

Thanks, should be fixed now. I moved the package to another dir and the build was still cached.
