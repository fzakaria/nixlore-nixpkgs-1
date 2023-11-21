From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-footnote: init 0.1.1
Date: Tue, 21 Nov 2023 10:47:09 +0000
Message-ID: <268866.rc1400386549@nixpkgs.nixlore.dev>
In-Reply-To: <268866.patch.b16e02b405d6@nixpkgs.nixlore.dev>
References: <268866@nixpkgs.nixlore.dev> <268866.patch.b16e02b405d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268866#discussion_r1400386549
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-footnote/default.nix b/pkgs/tools/text/mdbook-footnote/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "mdbook-footnote";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "daviddrysdale";
> +    repo = "mdbook-footnote";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
The tag has a "v" prefix.
