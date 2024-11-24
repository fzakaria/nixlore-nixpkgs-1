From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] affine: add affine building from source
Date: Sun, 24 Nov 2024 22:52:25 +0000
Message-ID: <358160.rc1855566344@nixpkgs.nixlore.dev>
In-Reply-To: <358160.patch.cb237b0342b6@nixpkgs.nixlore.dev>
References: <358160@nixpkgs.nixlore.dev> <358160.patch.cb237b0342b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358160#discussion_r1855566344
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine-bin/package.nix b/pkgs/by-name/af/affine-bin/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +    {
> +      # https://github.com/toeverything/AFFiNE/releases/tag/v0.18.1
> +      version = "0.18.1";
> +      githubSourceCode = fetchFromGitHub {
> +        owner = "toeverything";
> +        repo = "AFFiNE";
> +        rev = "8b066a4b398aace25a20508a8e3c1a381721971f";
> +        sha256 = "TWwojG3lqQlQFX3BKoFjJ27a3T/SawXgNDO6fP6gW4k=";

Use hash instead of sha256.
