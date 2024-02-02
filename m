From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.3.0
Date: Fri, 02 Feb 2024 09:22:46 +0000
Message-ID: <285702.rc1475782791@nixpkgs.nixlore.dev>
In-Reply-To: <285702.rc1475720876@nixpkgs.nixlore.dev>
References: <285702@nixpkgs.nixlore.dev> <285702.rc1475720876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285702#discussion_r1475782791
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-zulip-bridge/package.nix b/pkgs/by-name/ma/matrix-zulip-bridge/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'emoji = "^2.9"' 'emoji = "^2"' \
> +  '';
> +
> +  nativeBuildInputs = [
> +    python3.pkgs.poetry-core
> +  ];

Probably, I guess.
