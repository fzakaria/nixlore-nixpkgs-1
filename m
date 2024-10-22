From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angular-language-server: init at 18.2.0
Date: Tue, 22 Oct 2024 08:22:34 +0000
Message-ID: <350257.rc1810212535@nixpkgs.nixlore.dev>
In-Reply-To: <350257.rc1809334045@nixpkgs.nixlore.dev>
References: <350257@nixpkgs.nixlore.dev> <350257.rc1809334045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350257#discussion_r1810212535
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server-bin/package.nix b/pkgs/by-name/an/angular-language-server-bin/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  curl,
> +  common-updater-scripts,
> +  jq,
> +  unzip,
> +}:
> +
> +let
> +  owner = "angular";

You are right that they probably never change but I think it does not hurt either so I keep them in if that is ok.
