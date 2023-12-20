From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nlohmann_json_schema_validator: init at 2.3.0
Date: Wed, 20 Dec 2023 18:48:41 +0000
Message-ID: <275224.rc1433070109@nixpkgs.nixlore.dev>
In-Reply-To: <275224.patch.f6b24b3b68df@nixpkgs.nixlore.dev>
References: <275224@nixpkgs.nixlore.dev> <275224.patch.f6b24b3b68df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275224#discussion_r1433070109
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix b/pkgs/by-name/nl/nlohmann_json_schema_validator/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +, fetchFromGitHub
> +, nlohmann_json
> +, cmake
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "nlohmann_json_schema_validator";
> +  version = "2.3.0";
> +

```suggestion

  outputs = [ "out" "dev" ];

```
