From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zwave-js-ui: init at 9.27.8; nixos/zwave-js-ui: init module
Date: Mon, 30 Dec 2024 23:09:44 +0000
Message-ID: <336623.rc1899843313@nixpkgs.nixlore.dev>
In-Reply-To: <336623.patch.a322c9280a96@nixpkgs.nixlore.dev>
References: <336623@nixpkgs.nixlore.dev> <336623.patch.a322c9280a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336623#discussion_r1899843313
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zw/zwave-js-ui/package.nix b/pkgs/by-name/zw/zwave-js-ui/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "zwave-js-ui";
> +  version = "9.27.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "zwave-js";
> +    repo = "zwave-js-ui";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
Please, use the recently introduced `tag` argument.
