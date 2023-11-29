From: "rettetdemdativ" <rettetdemdativ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] invidtui: init at 0.3.6
Date: Wed, 29 Nov 2023 12:23:16 +0000
Message-ID: <270410.rc1409205329@nixpkgs.nixlore.dev>
In-Reply-To: <270410.rc1408275709@nixpkgs.nixlore.dev>
References: <270410@nixpkgs.nixlore.dev> <270410.rc1408275709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270410#discussion_r1409205329
X-GitHub-Login: rettetdemdativ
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

You're right. I initially disabled checks and simply forgot that I could re-enable them. I enabled them now.
