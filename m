From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Fri, 07 Mar 2025 13:36:01 +0000
Message-ID: <387888.rc1985072242@nixpkgs.nixlore.dev>
In-Reply-To: <387888.patch.cc4e46284299@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.patch.cc4e46284299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r1985072242
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "bitbox-bridge";
> +  version = "1.6.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "BitBoxSwiss";
> +    repo = "bitbox-bridge";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
