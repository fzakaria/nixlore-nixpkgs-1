From: "amerinor01" <amerinor01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source-meta-json-schema: init at 7.0.3
Date: Tue, 08 Apr 2025 07:23:15 +0000
Message-ID: <389197.rc2032560874@nixpkgs.nixlore.dev>
In-Reply-To: <389197.rc2009274261@nixpkgs.nixlore.dev>
References: <389197@nixpkgs.nixlore.dev> <389197.rc2009274261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389197#discussion_r2032560874
X-GitHub-Login: amerinor01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/source-meta-json-schema/package.nix b/pkgs/by-name/so/source-meta-json-schema/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sourcemeta";
> +    repo = "jsonschema";
> +    rev = "v${version}";
> +    hash = "sha256-x/bRLeH76zqcHxYodVrJYtb8CO35D3ZWYxHvvZ3Jg9A=";
> +  };
> +
> +  buildInputs = [

Done. Thank you!
