From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtk_uartboot: init at 0.1.1
Date: Sun, 10 Nov 2024 19:37:18 +0000
Message-ID: <333260.rc1835767036@nixpkgs.nixlore.dev>
In-Reply-To: <333260.patch.8b25590a258b@nixpkgs.nixlore.dev>
References: <333260@nixpkgs.nixlore.dev> <333260.patch.8b25590a258b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333260#discussion_r1835767036
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtk_uartboot/package.nix b/pkgs/by-name/mt/mtk_uartboot/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "mtk-uartboot";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "981213";
> +    repo = "mtk_uartboot";
> +    rev = "refs/v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
