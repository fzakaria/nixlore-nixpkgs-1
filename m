From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-dcap-default-qpl: init at version 1.21
Date: Mon, 06 Oct 2025 11:05:56 +0000
Message-ID: <338278.rc2405727593@nixpkgs.nixlore.dev>
In-Reply-To: <338278.patch.a0c1892fc4db@nixpkgs.nixlore.dev>
References: <338278@nixpkgs.nixlore.dev> <338278.patch.a0c1892fc4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338278#discussion_r2405727593
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sgx-dcap-default-qpl/package.nix b/pkgs/by-name/sg/sgx-dcap-default-qpl/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "sgx-dcap-default-qpl";
> +  version = "1.21";
> +  src = fetchFromGitHub {
> +    owner = "intel";
> +    repo = "SGXDataCenterAttestationPrimitives";
> +    rev = "dcap_${version}_reproducible";

```suggestion
    tag = "dcap_${version}_reproducible";
```
