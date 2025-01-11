From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.marqo: init at 3.11.0
Date: Sat, 11 Jan 2025 14:22:21 +0000
Message-ID: <335519.rc1912058268@nixpkgs.nixlore.dev>
In-Reply-To: <335519.patch.887a02ef6907@nixpkgs.nixlore.dev>
References: <335519@nixpkgs.nixlore.dev> <335519.patch.887a02ef6907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335519#discussion_r1912058268
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marqo/default.nix b/pkgs/development/python-modules/marqo/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    packaging
> +    pydantic
> +    requests
> +    typing-extensions
> +    requests-mock

I think requests-mock should go in nativeCheckInputs. Unless it is really used at runtime?
