From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] talecast: init at 0.1.39
Date: Tue, 02 Jul 2024 15:08:46 +0000
Message-ID: <321113.rc1662719229@nixpkgs.nixlore.dev>
In-Reply-To: <321113.patch.f16cfed8251c@nixpkgs.nixlore.dev>
References: <321113@nixpkgs.nixlore.dev> <321113.patch.f16cfed8251c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321113#discussion_r1662719229
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talecast/package.nix b/pkgs/by-name/ta/talecast/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "talecast";
> +  version = "0.1.39";
> +
> +  src = fetchFromGitHub {
> +    owner = "TBS1996";
> +    repo = pname;

```suggestion
    repo = "talecast";
```
it's generally considered bad practice to conflate the package and repository name. see https://github.com/NixOS/nixpkgs/issues/277994 for more
