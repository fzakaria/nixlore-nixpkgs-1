From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hybridbar: init at 0.4.9
Date: Wed, 06 Nov 2024 08:40:36 +0000
Message-ID: <353456.rc1830594688@nixpkgs.nixlore.dev>
In-Reply-To: <353456.patch.50ab91e9854c@nixpkgs.nixlore.dev>
References: <353456@nixpkgs.nixlore.dev> <353456.patch.50ab91e9854c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353456#discussion_r1830594688
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hybridbar/package.nix b/pkgs/by-name/hy/hybridbar/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "HybridBar";
> +  version = "0.4.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "vars1ty";
> +    repo = "HybridBar";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/${version}";
```

There's no `v` prefix at all.
