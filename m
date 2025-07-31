From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirpstack-gateway-mesh: init at 4.0.1
Date: Thu, 31 Jul 2025 06:24:12 +0000
Message-ID: <366030.rc2244460346@nixpkgs.nixlore.dev>
In-Reply-To: <366030.patch.33a7777925cd@nixpkgs.nixlore.dev>
References: <366030@nixpkgs.nixlore.dev> <366030.patch.33a7777925cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366030#discussion_r2244460346
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix b/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "chirpstack-gateway-mesh";
> +  version = "4.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "chirpstack";
> +    repo = "chirpstack-gateway-mesh";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
