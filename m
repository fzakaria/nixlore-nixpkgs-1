From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Wed, 13 Dec 2023 10:31:43 +0000
Message-ID: <271885.rc1425158824@nixpkgs.nixlore.dev>
In-Reply-To: <271885.r1779323281@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.r1779323281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1425158824
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openapi-generator-cli/default.nix b/pkgs/tools/networking/openapi-generator-cli/default.nix
> @@ -33,6 +33,7 @@ let this = stdenv.mkDerivation rec {
>      homepage = "https://github.com/OpenAPITools/openapi-generator";
>      changelog = "https://github.com/OpenAPITools/openapi-generator/releases/tag/v${version}";
>      sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    mainProgram = pname;

```suggestion
    mainProgram = "openapi-generator-cli";
```
