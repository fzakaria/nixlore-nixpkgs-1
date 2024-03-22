From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] single-file-cli: init at 1.1.49
Date: Fri, 22 Mar 2024 20:15:53 +0000
Message-ID: <283878.rc1536156293@nixpkgs.nixlore.dev>
In-Reply-To: <283878.patch.5d94d229fa81@nixpkgs.nixlore.dev>
References: <283878@nixpkgs.nixlore.dev> <283878.patch.5d94d229fa81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283878#discussion_r1536156293
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/single-file-cli/package.nix b/pkgs/by-name/si/single-file-cli/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    runHook postCheck
> +  '';
> +
> +  meta = {
> +    description = "CLI tool for saving a faithful copy of a complete web page in a single HTML file";
> +    homepage = "https://github.com/gildas-lormeau/single-file-cli";
> +    license = lib.licenses.agpl3;

error: attribute 'agpl3' missing
