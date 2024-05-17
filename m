From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ks: init at 0.0.4
Date: Fri, 17 May 2024 10:00:39 +0000
Message-ID: <312401.rc1604681301@nixpkgs.nixlore.dev>
In-Reply-To: <312401@nixpkgs.nixlore.dev>
References: <312401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312401#discussion_r1604681301
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/ks/default.nix b/pkgs/os-specific/darwin/ks/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ${pname} $out/bin/
> +  '';
> +
> +  meta = with lib; {

consider adding `mainProgram` https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
