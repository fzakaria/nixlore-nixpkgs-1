From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Mon, 19 Oct 2026 13:20:47 +0000
Message-ID: <388939.rc4314298369@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc3711491413@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc3711491413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r4314298369
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postal/package.nix b/pkgs/by-name/po/postal/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    ];
> +    gemConfig = defaultGemConfig;
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  inherit version src;
> +
> +  pname = "postal";

Sorry for the late reply, and thanks for the review!

I applied that change and moved `rubyEnv` into `passthru`.
