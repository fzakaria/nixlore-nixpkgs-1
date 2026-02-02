From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CalCLI: init at 0.0.6
Date: Mon, 02 Feb 2026 14:50:24 +0000
Message-ID: <411196.rc2754727534@nixpkgs.nixlore.dev>
In-Reply-To: <411196.patch.e304c22a2b19@nixpkgs.nixlore.dev>
References: <411196@nixpkgs.nixlore.dev> <411196.patch.e304c22a2b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411196#discussion_r2754727534
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calcli/package.nix b/pkgs/by-name/ca/calcli/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "n0rdy";
> +    repo = "calcli";
> +    rev = "62dd0320602691672de5c0dd3074502882a8e316";
> +    hash = "sha256-m970M/BlL1Z7D7/DhOtZVNO+qkKhlU+DAlpzrYMMOVw=";
> +  };
> +
> +  vendorHash = "sha256-knNmeM/i9ltdaxmLSsfQA/gK6Uwb4Of9r9cxXKkXP5Y=";
> +

```suggestion

ldflags = [
  "-s"
];

```
This is what we usually do for go packages.
