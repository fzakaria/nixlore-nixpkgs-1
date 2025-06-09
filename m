From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autokuma: init at 1.0.0
Date: Mon, 09 Jun 2025 14:12:15 +0000
Message-ID: <411493.rc2135802365@nixpkgs.nixlore.dev>
In-Reply-To: <411493.patch.6e3bd7ea41b1@nixpkgs.nixlore.dev>
References: <411493@nixpkgs.nixlore.dev> <411493.patch.6e3bd7ea41b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411493#discussion_r2135802365
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autokuma/package.nix b/pkgs/by-name/au/autokuma/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkg-config,
> +  openssl,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "AutoKuma";

```suggestion
  pname = "autokuma";
```

better to align with attribute name so it's easier to find in the store
