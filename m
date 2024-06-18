From: "gungun974" <gungun974@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Tue, 18 Jun 2024 04:55:09 +0000
Message-ID: <320463.rc1643782051@nixpkgs.nixlore.dev>
In-Reply-To: <320463.rc1643393960@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev> <320463.rc1643393960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#discussion_r1643782051
X-GitHub-Login: gungun974
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/fish-lsp/default.nix b/pkgs/development/tools/language-servers/fish-lsp/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    buildInputs = [
> +      fish
> +      nodejs
> +    ];
> +
> +    dontConfigure = true;
> +
> +    buildPhase = ''

Oh yes sorry I completely forgot that all official nixpkgs derivation called pre and post callback. 

Plus it's very practical so sorry to have forget `preBuild` / `postBuild` and `preInstall` / `postInstall`.
