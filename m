From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: init at 0.131.1
Date: Mon, 05 Aug 2024 15:30:34 +0000
Message-ID: <296424.rc1704298162@nixpkgs.nixlore.dev>
In-Reply-To: <296424.patch.e197edf9ed72@nixpkgs.nixlore.dev>
References: <296424@nixpkgs.nixlore.dev> <296424.patch.e197edf9ed72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296424#discussion_r1704298162
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  buildFeatures = [
> +    "feature_capable"
> +    "apply"
> +    "fetch"
> +    "foreach"
> +    "geocode"
> +    "to"
> +    "to_parquet"

> * `to_parquet` - enables the `parquet` option of the `to` command. This is a separate feature as it brings in the `duckdb` dependency, which markedly increases binary size and compile time.

🤔 I'd be for removing this one as well ahah.
