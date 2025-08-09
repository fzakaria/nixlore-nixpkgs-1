From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacti: init at 7.0
Date: Sat, 09 Aug 2025 21:26:35 +0000
Message-ID: <384916.rc2264982466@nixpkgs.nixlore.dev>
In-Reply-To: <384916.patch.134029ee0f33@nixpkgs.nixlore.dev>
References: <384916@nixpkgs.nixlore.dev> <384916.patch.134029ee0f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384916#discussion_r2264982466
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cacti/package.nix b/pkgs/by-name/ca/cacti/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "cacti";
> +  version = "7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "HewlettPackard";
> +    repo = "cacti";
> +    rev = "1ffd8dfb10303d306ecd8d215320aea07651e878";
> +    sha256 = "sha256-lrbrwKlaVvwEUDZA/n8I/zYNX3T8ltiBTYL94Ce5UQU=";

```suggestion
    hash = "sha256-lrbrwKlaVvwEUDZA/n8I/zYNX3T8ltiBTYL94Ce5UQU=";
```
for sri hash use hash
