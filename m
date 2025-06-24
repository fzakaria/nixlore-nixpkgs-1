From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nhentai: 0.5.3 -> 0.5.25
Date: Tue, 24 Jun 2025 07:53:36 +0000
Message-ID: <419395.rc2163219287@nixpkgs.nixlore.dev>
In-Reply-To: <419395.rc2162993993@nixpkgs.nixlore.dev>
References: <419395@nixpkgs.nixlore.dev> <419395.rc2162993993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419395#discussion_r2163219287
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nhentai/package.nix b/pkgs/by-name/nh/nhentai/package.nix
> @@ -1,31 +1,67 @@
> [...]
>  
> +let
> +  python =
> +    let
> +      packageOverrides = self: super: {
> +        iso8601 = super.iso8601.overridePythonAttrs (old: rec {
> +          version = "1.1.0";
> +          src = super.fetchPypi {

Thanks for taking your time for reviewing and explaining. Makes a lot of sense, I'll apply those changes as soon as I get back on this
