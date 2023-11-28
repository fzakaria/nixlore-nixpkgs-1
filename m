From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] invidtui: init at 0.3.6
Date: Tue, 28 Nov 2023 19:17:32 +0000
Message-ID: <270410.rc1408275709@nixpkgs.nixlore.dev>
In-Reply-To: <270410.patch.78944ff7a320@nixpkgs.nixlore.dev>
References: <270410@nixpkgs.nixlore.dev> <270410.patch.78944ff7a320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270410#discussion_r1408275709
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invidtui/package.nix b/pkgs/by-name/in/invidtui/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-zUr0zrIJPpqhHvL7PFFN7cgcgBXV+WHO/eRes7+HzxM=";
> +  };
> +
> +  vendorHash = "sha256-cKvY3/3N3SESBVol7Af3M3mJaPwxLzd/rKN8P+qh7sY=";
> +
> +  doCheck = false;

Why are the checks disabled? It seems to build with checks enabled, too.
