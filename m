From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Sun, 29 Sep 2024 04:47:00 +0000
Message-ID: <344225.rc1779906886@nixpkgs.nixlore.dev>
In-Reply-To: <344225.patch.2bd8a88ea5b7@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.patch.2bd8a88ea5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1779906886
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchTarball {
> +    url = "https://www.dbvis.com/product_download/dbvis-${version}/media/dbvis_linux_${underscoreVersion}.tar.gz";
> +    sha256 = "sha256:17kbf444n21jawr55w4lr0l216rdjf4w3cykj04i1h2hqbjswvp8";

```suggestion
    hash = "sha256:17kbf444n21jawr55w4lr0l216rdjf4w3cykj04i1h2hqbjswvp8";
```
