From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmarc-report-converter: init at 0.6.5
Date: Sun, 31 Dec 2023 23:20:01 +0000
Message-ID: <277524.rc1438938685@nixpkgs.nixlore.dev>
In-Reply-To: <277524.patch.f01c62a9206f@nixpkgs.nixlore.dev>
References: <277524@nixpkgs.nixlore.dev> <277524.patch.f01c62a9206f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277524#discussion_r1438938685
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmarc-report-converter/package.nix b/pkgs/by-name/dm/dmarc-report-converter/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "tierpod";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-4rAQhZmqYldilCKomBfuyqS0vcUg5yS4nqp84XSjam4=";
> +  };
> +

`--version` isn't showing a version, you probably have to add that with ldflags
