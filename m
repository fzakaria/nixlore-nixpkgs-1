From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Sat, 30 Nov 2024 21:28:34 +0000
Message-ID: <323382.rc1864558825@nixpkgs.nixlore.dev>
In-Reply-To: <323382.r2471166164@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.r2471166164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1864558825
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
> @@ -1,39 +1,48 @@
> [...]
>    meta = with lib; {
> -    description = "Python app to convert comic/manga files or folders to EPUB, Panel View MOBI or E-Ink optimized CBZ";
> +    description =
> +      "Python app to convert comic/manga files or folders to EPUB, Panel View MOBI or E-Ink optimized CBZ";
>      homepage = "https://kcc.iosphe.re";
>      license = licenses.isc;
> -    maintainers = with maintainers; [ dawidsowa ];
> +    maintainers = with maintainers; [ dawidsowa adfaure ];

Should probably add `mainProgram = "kcc"` to the `meta` fields here.
