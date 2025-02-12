From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Wed, 12 Feb 2025 08:10:01 +0000
Message-ID: <348202.rc1952165983@nixpkgs.nixlore.dev>
In-Reply-To: <348202.patch.6e786e0df365@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.patch.6e786e0df365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r1952165983
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-sdk-for-cpp/package.nix b/pkgs/by-name/az/azure-sdk-for-cpp/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "azure-sdk-for-cpp";
> +  version = "1.14.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Azure";
> +    repo = "azure-sdk-for-cpp";
> +    rev = "azure-identity_1.10.0";

```suggestion
    tag = "azure-identity_1.10.0";
```
