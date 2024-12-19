From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apftool-rs: init at 0-unstable-2024-01-05
Date: Thu, 19 Dec 2024 05:35:29 +0000
Message-ID: <354398.rc1891179744@nixpkgs.nixlore.dev>
In-Reply-To: <354398.patch.b80bab4b7dcf@nixpkgs.nixlore.dev>
References: <354398@nixpkgs.nixlore.dev> <354398.patch.b80bab4b7dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354398#discussion_r1891179744
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apftool-rs/package.nix b/pkgs/by-name/ap/apftool-rs/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "suyulin";
> +    repo = "apftool-rs";
> +    rev = "92d8a1b88cb79a53f9e4a70fecee481710d3565b";
> +    hash = "sha256-0+eKxaLKZBRLdydXxUbifFfFncAbthUn7AB8QieWaXM=";
> +  };
> +
> +  cargoHash = "sha256-tijhuiuJhOirnRdDXRNafh3SxBmX65zPE5HJnHBUj30=";

```suggestion
  cargoHash = "sha256-6lYokd0jwpBWCQ+AbN6ptZYXGcy41GHPbnTELUjPbyA=";
```
Is the value I get.
