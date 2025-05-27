From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CalCLI: init at 0.0.6
Date: Tue, 27 May 2025 08:05:15 +0000
Message-ID: <411196.rc2108512520@nixpkgs.nixlore.dev>
In-Reply-To: <411196.patch.e304c22a2b19@nixpkgs.nixlore.dev>
References: <411196@nixpkgs.nixlore.dev> <411196.patch.e304c22a2b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411196#discussion_r2108512520
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calcli/package.nix b/pkgs/by-name/ca/calcli/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "62dd0320602691672de5c0dd3074502882a8e316";
> +    hash = "sha256-m970M/BlL1Z7D7/DhOtZVNO+qkKhlU+DAlpzrYMMOVw=";
> +  };
> +
> +  vendorHash = "sha256-knNmeM/i9ltdaxmLSsfQA/gK6Uwb4Of9r9cxXKkXP5Y=";
> +
> +  meta = {
> +    description = "An overengineered (because it's fun) cross-platform CLI calculator app with a rich set of features";

Nit

```suggestion
    description = "Cross-platform CLI calculator app with a rich set of features";
```

It is recommended to not start the description with an article and avoid subjective (we could argue if this is subjective) language.
