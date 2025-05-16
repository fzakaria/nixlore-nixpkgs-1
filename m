From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwu-colors: init at 0.4.0
Date: Fri, 16 May 2025 04:06:04 +0000
Message-ID: <407421.rc2092283062@nixpkgs.nixlore.dev>
In-Reply-To: <407421.patch.90b17462ed9c@nixpkgs.nixlore.dev>
References: <407421@nixpkgs.nixlore.dev> <407421.patch.90b17462ed9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407421#discussion_r2092283062
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uw/uwu-colors/package.nix b/pkgs/by-name/uw/uwu-colors/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  cargoHash = "sha256-R/IZUFr8Cir34c+C7Kq6FTFEERiInGMF8yFcC0uQ7Us=";
> +
> +  meta = {
> +    description = "Simple LSP server made to display colors via textDocument/documentColor";
> +    homepage = "https://codeberg.org/q60/uwu_colors";
> +    license = lib.licenses.unlicense;
> +    maintainers = with lib.maintainers; [ vel ];

missing `mainProgram`
